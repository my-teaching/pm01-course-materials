# Первый Dockerfile: собери и запусти собственный образ

В терминале **Codespaces** из этого каталога:

```bash
docker build -t pm01-greeting:1.0 .
docker image ls
docker run --rm pm01-greeting:1.0
```

Этот образ основан на официальном `alpine:3.21`. Dockerfile содержит `FROM`, `WORKDIR`, `COPY`, `RUN`, `CMD`. Скрипт выполняется при запуске контейнера и завершается; Dockerfile собирается **раньше**, при `docker build`.

Измените сообщение в `greeting.sh`, повторите `docker run --rm pm01-greeting:1.0`: **старое сообщение останется**. Затем выполните `docker build -t pm01-greeting:1.0 .` и `docker run --rm pm01-greeting:1.0` снова — сообщение изменится, поскольку собран новый образ.

Для `ENTRYPOINT` и его отличий от `CMD` откройте [лекцию](../../../08-docker-basics.md). Этот пример независим от рабочих контейнеров `pm01-lab`.
