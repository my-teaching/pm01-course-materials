# Установка Docker и проверка рабочего окружения: Windows, Linux, macOS

**Для основной практики ПМ.01 рекомендуется GitHub Codespaces.** В учебном devcontainer предусмотрен Docker, поэтому локальная установка не обязательна. Если требуется изучать Docker Desktop или запускать контейнеры на собственном компьютере, используйте подходящую инструкцию ниже.

## Сначала: где запускаются контейнеры?

| Где открыт терминал? | Где работает Docker Engine? | Что означает `127.0.0.1`? |
|---|---|---|
| В GitHub Codespaces | В рабочем Linux-окружении Codespace | Сам Codespace; браузер открывает порт через **Ports** |
| В PowerShell Windows с Docker Desktop | В Linux-среде Docker Desktop | Локальный компьютер Windows, если порт проброшен |
| В терминале Linux с Docker Engine | На локальном Linux-хосте | Локальный компьютер Linux |
| В Terminal macOS с Docker Desktop | В Linux-среде Docker Desktop | Локальный Mac, если порт проброшен |

Не устанавливайте Docker «на всякий случай»: сначала откройте нужную среду и проверьте `docker version`.

## 1. Windows: Docker Desktop и WSL 2

1. Откройте официальную [инструкцию Docker Desktop для Windows](https://docs.docker.com/desktop/setup/install/windows-install/) и убедитесь, что ваша версия ОС поддерживается. Проверьте виртуализацию, свободную память и права на установку.
2. В PowerShell выполните `wsl --status` и `wsl --version`. Если WSL отсутствует, для поддерживаемой системы настройте его по [документации Microsoft](https://learn.microsoft.com/windows/wsl/install). Пример команды, которую при необходимости выполняют с достаточными правами: `wsl --install`; может потребоваться перезагрузка.
3. Скачайте официальный установщик Docker Desktop. Выберите поддерживаемый backend, обычно **WSL 2** для Linux-контейнеров. Следуйте указаниям установщика.
4. Запустите Docker Desktop и дождитесь сообщения о готовности движка. Убедитесь, что используете **Linux containers**, если соответствующий переключатель доступен.
5. В **новом** окне PowerShell выполните:

```powershell
docker --version
docker version
docker compose version
docker run --rm hello-world
```

`hello-world` — короткий тестовый контейнер, он скачивается при необходимости, печатает сообщение и завершается. Отсутствие команды `docker` — проблема установки CLI; наличие клиента при ошибке соединения с Server — проблема запуска/доступа к Engine.

**PowerShell ≠ Bash.** В PowerShell команды `ls`, `cat` могут работать как псевдонимы, но перенаправления, кавычки и скрипты `*.sh` имеют отличия. Основные Linux-практики удобнее выполнять в Codespaces или WSL.

## 2. Linux: Docker Engine

Для обычного локального Linux-сервера чаще используют **Docker Engine**, а не Docker Desktop. Конкретные команды установки зависят от дистрибутива и его версии: [официальный перечень дистрибутивов](https://docs.docker.com/engine/install/).

Для **Ubuntu** порядок следующий:

1. Проверьте поддерживаемую версию Ubuntu и отсутствие конфликтующих старых пакетов по [официальной инструкции](https://docs.docker.com/engine/install/ubuntu/).
2. Добавьте официальный пакетный репозиторий Docker и его ключ, **используя команды из инструкции для своей версии Ubuntu**. Не копируйте репозиторий Ubuntu в Debian/Fedora.
3. Установите движок и плагины (после настройки официального репозитория):

```bash
sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl status docker
sudo docker run --rm hello-world
```

4. Для проверки обычным пользователем можно выполнить `docker version`. Если доступа нет, не применяйте `chmod 666 /var/run/docker.sock` и не выдавайте права всем подряд. См. [официальные постустановочные шаги](https://docs.docker.com/engine/install/linux-postinstall/).

**Безопасность:** добавление пользователя в группу `docker` предоставляет очень широкие полномочия, близкие к root. На учебном/чужом компьютере настройка прав выполняется по правилам администратора. У Docker также есть rootless-режим, но он не нужен для базового знакомства.

Для Fedora, Debian и других дистрибутивов используйте **соответствующую** страницу установки, а не пакетную команду Ubuntu.

## 3. macOS: Docker Desktop

1. Выберите правильный установщик на [официальной странице Docker Desktop для Mac](https://docs.docker.com/desktop/setup/install/mac-install/): **Apple Silicon** или **Intel**.
2. Проверьте поддерживаемую версию macOS, память и свободное место.
3. Установите Docker Desktop согласно инструкции, запустите приложение, предоставьте запрошенные разрешения и дождитесь готовности Engine.
4. Откройте Terminal и выполните:

```bash
docker --version
docker version
docker compose version
docker run --rm hello-world
```

На macOS Linux-контейнеры выполняются не напрямую на ядре macOS, а в Linux-среде Docker Desktop. Поэтому `uname -s` на Mac и внутри Linux-контейнера покажут разное.

## 4. Общее упражнение после установки

В терминале с работающим Engine выполните:

```bash
docker pull alpine:3.21
docker image ls
docker run --rm alpine:3.21 cat /etc/os-release
docker ps -a
docker compose version
```

Объясните: какую часть мы скачали, какую запустили, где выполнялась команда `cat`, почему контейнер завершился и что удалил флаг `--rm`.

## 5. Если установка не удалась

| Симптом | Что проверить |
|---|---|
| `docker: command not found` | Установлен ли CLI, открыт ли новый терминал, доступен ли `PATH` |
| `Cannot connect to the Docker daemon` | Запущен ли Docker Desktop/служба Docker, корректный ли context |
| `permission denied` при подключении к Docker | Политика доступа к socket/службе; не решать через всемирно доступный сокет |
| Не запускается Docker Desktop на Windows | Версия Windows, WSL 2, виртуализация, системная политика |
| Не скачивается `hello-world` | Интернет, прокси, DNS, ограничения реестра, место на диске |
| `docker compose` не распознаётся | Наличие современного Compose plugin, проверка `docker compose version` |

**Не вводите** случайные `sudo curl | sh` из сторонних сайтов. Учебная установка не должна требовать отключения антивируса или публикации Docker API в сети.

## 6. Что открывать далее

[Docker с нуля](../08-docker-basics.md) → [первый Dockerfile](../examples/docker/dockerfile-hello/) → [Docker Compose и стенд](../09-docker-compose.md).
