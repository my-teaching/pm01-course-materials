# 08. Cisco Packet Tracer с нуля

Packet Tracer — симулятор устройств и протоколов Cisco, не реальная сеть. Официальная страница: https://www.netacad.com/resources/lab-downloads . Создайте/используйте учебный аккаунт Cisco, загрузите пакет для Windows, macOS или поддерживаемого Linux. Версия 8.2.x подходит для учебного примера, если доступна; актуальную совместимую версию согласуйте с преподавателем. Не скачивайте неофициальные архивы. На macOS и Linux следуйте инструкции конкретного установщика. В Codespaces ставить GUI не требуется.

## Интерфейс

Logical — рабочее поле, нижняя панель — устройства и Connections. Перетащите 1941, 2960, PC и Server. Клик по устройству открывает вкладки Physical, Config, CLI; у PC — Desktop. Realtime показывает работу, Simulation позволяет пошагово наблюдать PDU. Сначала соедините кабели Copper Straight-Through; дождитесь зелёных индикаторов, при необходимости проверьте интерфейс. Не подключайте к реальному оборудованию колледжа.

![Пример сети](assets/network.svg)

Для демонстрации PC1 .10 и PC2 .11 в 192.168.10.0/24, Server 192.168.20.10/24; шлюзы .1 соответствующих сетей. На PC Desktop → IP Configuration; на Server Services → HTTP On. PC на Fa0/1–2, Server на Fa0/3, trunk Gi0/1 → Gi0/0.

## CLI коммутатора

`enable` — privileged EXEC (#), `configure terminal` — глобальная конфигурация (config)#, `interface` — настройка порта, `exit` — уровень выше, `end` — выход к #. Tab дополняет команду, `?` показывает доступные варианты.

```text
enable
configure terminal
vlan 10
 name CLIENTS
exit
vlan 20
 name SERVERS
exit
interface range fa0/1 - 2
 switchport mode access
 switchport access vlan 10
exit
interface fa0/3
 switchport mode access
 switchport access vlan 20
exit
interface gi0/1
 switchport mode trunk
 switchport trunk allowed vlan 10,20
exit
end
show vlan brief
show interfaces trunk
```

Ожидаемо: VLAN 10 содержит Fa0/1 и Fa0/2, VLAN 20 — Fa0/3; Gi0/1 отображается как trunk с VLAN 10,20. Это учебное ожидание, не фактический вывод. Если `show interfaces trunk` пуст, проверьте кабель и состояние.

## Маршрутизатор и проверка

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

Подинтерфейсы должны быть up/up, обе сети connected. На PC Command Prompt `ping 192.168.20.10`, Desktop → Web Browser `http://192.168.20.10`. Первый ping может потерять пакет при ARP; повторите. Затем в глобальной конфигурации создайте ACL из [предыдущей главы](07-networks.md) и примените `interface gi0/0.10` → `ip access-group S2_CLIENTS in` → `end`. `show access-lists`, `show ip interface gi0/0.10`. HTTP работает, ping к серверу нет. Проверьте два PC. В Simulation выберите фильтры ARP/ICMP/TCP/HTTP, используйте Capture/Forward, откройте детали PDU и объясните путь. Снимки не должны изображать несуществующие результаты.

Сохраните `copy running-config startup-config` на обоих устройствах (Enter), затем File → Save As `.pkt`. В S2-03 адреса, номера VLAN и порты берите из личного варианта, а не этого демонстрационного примера. [Тренажёр](trainers/network.html) моделирует только небольшую часть CLI и не заменяет .pkt.

## Самопроверка диагностики

В [тренажёре сети](trainers/network.html) сначала добейтесь базовой связности, затем примените ACL. Разберите ситуации с access-портом, trunk, шлюзом и направлением фильтрации. Это независимая двухсегментная модель, не готовая топология компании. На стенде пользуйтесь адресами своего варианта и матрицей своей компании.
