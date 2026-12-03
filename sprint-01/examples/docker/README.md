# Примеры Docker: один образ и отдельный Nginx-сайт

Для первого знакомства с `FROM`, `RUN`, `WORKDIR`, `COPY` и `CMD` откройте **[dockerfile-hello/](dockerfile-hello/)**. После этого переходите к демо Nginx ниже.

Эта лаборатория **не меняет основной стенд**. Мы намеренно используем другой порт — **8090**. Нужен Docker в Codespaces или на локальном компьютере.

Из каталога `sprint-01/examples/docker`:

```bash
docker compose up -d
docker compose ps
curl -i http://127.0.0.1:8090/
docker compose logs --tail 20
docker compose down
```

Как работает пример:

- Compose создаёт сервис `web` из готового образа Nginx.
- В папке `site/` лежит обычный HTML-файл.
- Текущий каталог монтируется в контейнер **только для чтения**.
- `127.0.0.1:8090:80` означает: локальный 8090 → Nginx 80.

**Дополнительно:** чтобы сравнить образ и контейнер, можно собрать статический образ из `Dockerfile`:

```bash
docker build -t pm01-web-demo .
docker run --rm --name pm01-web-sample -p 127.0.0.1:8091:80 pm01-web-demo
```

Во втором терминале проверьте `curl http://127.0.0.1:8091/`. Остановите демонстрацию `Ctrl+C`.

В этом примере нет БД и нет паролей. Основная лаборатория — отдельный репозиторий `pm01-infrastructure-lab`.
