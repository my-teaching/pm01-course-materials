# Спринт №1 · Развёртывание инфраструктуры

**Цель:** создать личную рабочую Linux-среду, понять связь GitHub → Codespaces → Nginx → Node.js API → PostgreSQL и научиться проверять результат техническими средствами. Всего 18 пар.

![Общая архитектура](assets/architecture.svg)

## Навигатор по четырём задачам

| Этап | Лекции | Практический результат |
|---|---|---|
| **S1-01** · рабочее окружение | [YouGile](01-yougile-agile-kanban.md), [Codespaces](02-github-codespaces.md), [Linux](03-linux-terminal-shell.md), [Git](04-git-version-control.md), [SSH](05-ssh-https-sftp.md) | Свой репозиторий, терминал, файл варианта, коммит |
| **S1-02** · веб-сервер | [Сеть и HTTP](06-http-network-ports.md), [Nginx](07-nginx.md), [Docker: основы](08-docker-basics.md), [Compose](09-docker-compose.md) | HTML по пути варианта, HTTP 200 и журнал запроса |
| **S1-03** · приложение и база | [Compose](09-docker-compose.md), [Node.js и API](10-nodejs-rest-api.md), [PostgreSQL](11-postgresql-sql.md), [API-клиенты](12-api-clients.md) | Сервисы подняты, заявка создана по API и проверена SQL |
| **INC-01** · диагностика | [Методика расследования](13-diagnostics.md) | Причина, проверка и восстановление работоспособности |

Этапы ориентировочно: 1–4, 5–8, 9–14, 15–16 пары; 17–18 пары — проверка и итоги. **Темп может изменяться по решению преподавателя.**

## Учебные главы — рекомендуемый порядок чтения

0. [Рабочее место: Windows, Linux, macOS и Codespaces](00-local-workstations.md)
1. [YouGile, Agile, Scrum и Kanban](01-yougile-agile-kanban.md)
2. [GitHub и Codespaces](02-github-codespaces.md)
3. [Linux, терминал, Bash, sh, Zsh](03-linux-terminal-shell.md)
4. [Git: история изменений и личные репозитории](04-git-version-control.md)
   - [04а. Ветки, merge и конфликты](04a-git-branches.md)
5. [SSH, HTTPS, ключи, SFTP и GitHub CLI](05-ssh-https-sftp.md)
6. [IP, DNS, порты, TCP, HTTP и TLS](06-http-network-ports.md)
7. [Nginx: раздача файлов, proxy_pass и логи](07-nginx.md)
   - [07а. Администрирование Nginx в Linux и Docker](07a-nginx-administration.md)
8. [Docker с нуля: Docker Hub, образы, контейнеры, команды, Dockerfile](08-docker-basics.md)
9. [Docker Compose: сервисы, сети, тома и диагностика](09-docker-compose.md)
   - [09а. Сетевая архитектура Docker: Bridge, маршрутизация, NAT и проксирование](09a-docker-networking.md) — дополнительное изучение.
   - [09б. Переменные окружения: первые шаги](09b-environment-variables.md) — основы; подробнее во втором спринте.
10. [Node.js и REST API](10-nodejs-rest-api.md)
11. [PostgreSQL и SQL](11-postgresql-sql.md)
12. [Выбираем API-клиент: curl, Bruno, Postman, Insomnia](12-api-clients.md)
13. [Диагностика и правила работы с инцидентами](13-diagnostics.md)

Для самостоятельной установки Docker: [Windows, Linux и macOS](guides/docker-installation.md). До знакомства с Compose полезно собрать [первый Dockerfile](examples/docker/dockerfile-hello/).

## Быстрые ссылки

[Как выбрать локальную среду](00-local-workstations.md) · [Примеры](examples/) · [Тренажёры](trainers/) · [SVG-схемы](assets/)

## Особенности нашего стенда

- **Одна архитектура**, три учебные компании: `TechStore (Уч. практика)`, `LogiTrans (Уч. практика)`, `ServicePro (Уч. практика)`.
- Индивидуальный вариант указан в вашей подзадаче YouGile. Перед выбором проверьте, что он есть в `data/variants.json` **вашей копии стенда**. Фактическое распределение групп: TechStore `1.1–1.4`, LogiTrans `2.1–2.5`, ServicePro `3.1–3.5`; `1.5` может оставаться в архивном шаблоне как резервный вариант.
- В работающем проекте снаружи доступен **Nginx на `127.0.0.1:8080`**; внутренние сервисы `app:3000` и `db:5432` доступны контейнерам по сети Compose.
- Настоящее API содержит маршруты `GET /api/health`, `GET /api/info`, `GET /api/tickets`, `POST /api/tickets`, `PATCH /api/tickets/:id/status`.
- Для создания заявки обязателен **`unit_code`** вашего варианта, а также `title`. Не путайте поле `unit_code` с `department` из чужих учебников.
- Для S1-01 **не требуется** запускать всю систему Docker. Это задача про окружение, Git и основы Linux.

## Как пользоваться практическими примерами

Каталоги в `examples/` независимы от стенда, чтобы при изучении Bash, SQL или Nginx случайно не испортить выполненную работу. Перед выполнением любой команды убедитесь, **в какой папке** открыт терминал.

Примеры в учебнике могут иметь другие тестовые порты (`8090`, `3001`), чтобы не занимать порт основной лаборатории `8080`. Это не ошибка: они специально отделены от стенда.

## Вопросы и сдача

По учебным главам удобно готовиться. Но чтобы получить статус **«Принято»**, необходимо выполнить критерии **своей подзадачи YouGile** и приложить проверяемый результат, а не только ответы на вопросы из конспекта.
