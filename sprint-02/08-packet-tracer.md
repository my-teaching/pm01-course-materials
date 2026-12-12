# 08. Cisco Packet Tracer: от связности к защите

Если уже умеете собирать топологии, не повторяйте весь интерфейс. Начните со [схемы примера](#2-соберите-небольшую-сеть) и проверьте себя на каждом этапе.

## 1. Подготовьте программу

[Официальная загрузка Cisco](https://www.netacad.com/resources/lab-downloads). Установите совместимую версию на локальном компьютере, не в Codespaces. Работайте только в симуляторе.

<details>
<summary>Если забыли интерфейс</summary>

Logical — рабочее поле, нижняя панель — устройства и Connections. Вкладка CLI — команды устройств, Desktop — настройки PC, Services — службы Server. Realtime показывает текущую работу; Simulation позволяет шаг за шагом изучать пакеты.

</details>

## 2. Соберите небольшую сеть

![Пример сети](assets/network.svg)

Возьмите R1 (1941), SW1 (2960), два PC и Server. Это независимый пример, не вариант компании.

| Устройство | IP /24 | Шлюз | Порт SW |
|---|---|---|---|
| PC1 | 192.168.10.10 | 192.168.10.1 | Fa0/1 |
| PC2 | 192.168.10.11 | 192.168.10.1 | Fa0/2 |
| Server | 192.168.20.10 | 192.168.20.1 | Fa0/3 |

SW Gi0/1 соединяется с R1 Gi0/0. Укажите адреса в Desktop → IP Configuration; на Server включите Services → HTTP. Устройства соедините Copper Straight-Through. Пока ничего не фильтруем.

## 3. Разделите сеть на VLAN

Зачем: на одном коммутаторе можно разместить разные логические сегменты и разделить их широковещательный обмен. Для примера создадим две VLAN.

На коммутаторе:

```text
enable
configure terminal
vlan 10
 name CLIENTS
exit
vlan 20
 name SERVERS
exit
```

`enable` открывает привилегированный режим, `configure terminal` — настройку. `exit` возвращает на уровень выше, `end` — к привилегированному режиму. Tab дополняет команду, `?` показывает варианты.

Теперь привяжите порты к VLAN. Порт access обслуживает конечное устройство одной VLAN.

```text
interface range fa0/1 - 2
 switchport mode access
 switchport access vlan 10
exit
interface fa0/3
 switchport mode access
 switchport access vlan 20
exit
end
show vlan brief
```

**Проверка:** PC1 и PC2 должны обмениваться ping. Сервер в другой VLAN пока недоступен. Если первый тест не проходит, проверьте адреса и membership портов.

## 4. Передайте VLAN до маршрутизатора

Trunk переносит несколько VLAN по одному соединению. Настройте Gi0/1 коммутатора:

```text
configure terminal
interface gi0/1
 switchport mode trunk
 switchport trunk allowed vlan 10,20
end
show interfaces trunk
```

Обе VLAN должны быть в разрешённом списке. На 2960 отдельная команда trunk encapsulation не нужна.

## 5. Свяжите подсети

На R1 физический порт нужно включить. Каждый подинтерфейс принимает свою VLAN и становится её шлюзом.

```text
enable
configure terminal
interface gi0/0
 no shutdown
exit
interface gi0/0.10
 encapsulation dot1Q 10
 ip address 192.168.10.1 255.255.255.0
exit
interface gi0/0.20
 encapsulation dot1Q 20
 ip address 192.168.20.1 255.255.255.0
exit
end
show ip interface brief
show ip route
```

**Проверка:** оба подинтерфейса up/up, обе сети connected. С PC выполните `ping 192.168.20.10`, затем откройте `http://192.168.20.10`. Если первый ping теряет пакет из-за ARP, повторите его. Не переходите к ACL, пока базовая связь не работает.

## 6. Разрешите только нужный трафик

В [главе 07](07-networks.md#сетевой-acl) дан пример списка `S2_CLIENTS`. Разберите три строки списка: сначала HTTP к серверу, затем запрет других обращений в его сеть, в конце разрешение прочего трафика.

Создайте список на R1 по этому примеру. Включите его на входе клиентского подинтерфейса:

```text
configure terminal
interface gi0/0.10
 ip access-group S2_CLIENTS in
end
show access-lists
show ip interface gi0/0.10
```

Теперь сравните HTTP и ping к серверу. Первый должен работать, второй — нет. `in` здесь означает поступление пакета от клиентской VLAN в маршрутизатор. Если запрет не срабатывает, проверьте интерфейс, направление и порядок правил.

## 7. Закрепите принцип

В Simulation оставьте ARP, ICMP, TCP, HTTP. Проследите один запрос по Capture/Forward. Сохраните конфигурации командой `copy running-config startup-config` на SW и R1, затем сам проект `.pkt`.

Перенесите принцип на свой вариант S2-03: адреса, количество VLAN и устройств, правила доступа берите из условий компании. Не копируйте этот пример как своё решение. [Тренажёр сети](trainers/network.html) поможет повторить диагностику; это модель, а не настоящий IOS.
