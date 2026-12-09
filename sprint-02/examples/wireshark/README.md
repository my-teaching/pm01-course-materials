# Синтетический захват HTTP

[http-demo.pcap](http-demo.pcap) — искусственно созданные кадры Ethernet/IPv4/TCP/HTTP. Это не захват реальной сети, а безопасный учебный файл. Адреса TEST-NET 192.0.2.10 и 192.0.2.20, порт 80. Откройте в Wireshark через File → Open, попробуйте `tcp`, `http`, `tcp.flags.syn == 1`, `http.request`, `http.response.code == 200`, `tcp.stream == 0`. Сравните номера последовательности и ACK, выберите Follow TCP Stream. В файле 10 пакетов: handshake, GET, ответ, закрытие соединения.

[generate-demo.py](generate-demo.py) — генератор с фиксированными синтетическими данными; не подключается к сети. Запускать для упражнения необязательно.
