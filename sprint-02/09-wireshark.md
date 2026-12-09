# 09. Wireshark: наблюдаем сетевой трафик

Wireshark получает копии пакетов с выбранного интерфейса, разбирает протоколы и позволяет искать события. Он не маршрутизатор и не фильтрует реальный трафик. В коммутируемой сети виден трафик, доступный точке захвата, не вся сеть. Не захватываем чужой трафик. Packet Tracer работает в симуляции: виртуальные PDU смотрят в Simulation, а не в локальном Wireshark.

![Точка наблюдения](assets/wireshark.svg)

## Установка

https://www.wireshark.org/download.html — официальный источник. Windows: Npcap, loopback interface; macOS: пакет и ChmodBPF для прав захвата; Linux: пакет wireshark дистрибутива и настройки capture permissions (в Debian/Ubuntu по правилам пакета, может требоваться новый сеанс). GUI от root не запускаем. Выбираем интерфейс по цели: Wi-Fi/Ethernet — локальный сетевой обмен, loopback — запросы на 127.0.0.1. Локальный анализатор не видит внутренний Docker Bridge удалённого Codespace; HTTPS к облаку обычно зашифрован.

## Готовый учебный PCAP

Если захват недоступен из-за прав, откройте [http-demo.pcap](examples/wireshark/http-demo.pcap) в реальном Wireshark через File → Open. Это синтетический Ethernet/TCP/HTTP обмен, не данные из чужой сети. [Описание и генератор](examples/wireshark/README.md). Фильтры `http`, `tcp.flags.syn == 1`, `tcp.stream == 0`.

## Первый безопасный захват

На своём компьютере с Python 3 откройте пустой каталог. Запустите `python3 -m http.server 18084 --bind 127.0.0.1` (Windows: `py -3 ...` с теми же аргументами). Запустите Wireshark, выберите lo/lo0/Npcap Loopback Adapter, двойной клик или Start. В другом терминале `curl http://127.0.0.1:18084/` (Windows: `curl.exe`). Остановите захват красной кнопкой, сервер Ctrl+C. Фильтр отображения `tcp.port == 18084`. Если HTTP не распознан — Decode As → HTTP. В случае отсутствия пакетов проверьте интерфейс, порт и разрешения.

![Макет окна](assets/wireshark-window.svg)

Верхняя панель: display filter. Список: No., Time, Source, Destination, Protocol, Length, Info. Средняя панель: раскрываем Frame, Ethernet/loopback, IPv4, TCP, HTTP. Нижняя — байты, выделенная часть соответствует выбранному полю. На loopback канальный заголовок может отличаться от Ethernet. TCP handshake: SYN, SYN/ACK, ACK, затем данные; ответы могут быть в нескольких сегментах. Follow → TCP Stream собирает потоки одного соединения. HTTP может быть виден открытым текстом, TLS защищает содержимое; не пытайтесь перехватывать чужие секреты.

| Capture filter (до захвата) | Display filter (после) |
|---|---|
| `tcp port 18084` | `tcp.port == 18084` |
| `host 127.0.0.1` | `ip.addr == 127.0.0.1` |
| `tcp` | `tcp.flags.syn == 1` |

Capture filter определяет, что попадёт в файл; display filter только скрывает/показывает уже сохранённые пакеты. `http.request`, `http.response.code == 200`, `tcp.stream == 0`, `dns`, `arp`, `icmp` — примеры display filters. Не все будут совпадать в локальном тесте. Сохраните разрешённый учебный захват через File → Save As `.pcapng`; не публикуйте реальные захваты с персональными данными. Сопоставьте время, протокол, адреса и ответ, не делайте вывод об атаке только из одного пакета.

[Официальное руководство](https://www.wireshark.org/docs/wsug_html_chunked/) · [Тренажёр пакетов](trainers/wireshark.html). В S2 знакомство; углублённый анализ — S3.
