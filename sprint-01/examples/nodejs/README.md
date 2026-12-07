# Мини-API Node.js без внешних пакетов

**Запуск из каталога `sprint-01/examples/nodejs`:**

```bash
node server.mjs
```

В другом терминале:

```bash
curl -i http://127.0.0.1:3001/api/health
curl -i http://127.0.0.1:3001/api/tickets
curl -i -X POST http://127.0.0.1:3001/api/tickets \
  -H 'Content-Type: application/json' \
  -d '{"title":"Тест","unit_code":"TS-11"}'
```

Этот API специально хранит записи **только в памяти процесса**. После перезапуска записи теряются. Это позволяет объяснить, для чего в основной системе нужен PostgreSQL. Пример слушает `127.0.0.1:3001` и **не заменяет** основной стенд с портом 8080.
