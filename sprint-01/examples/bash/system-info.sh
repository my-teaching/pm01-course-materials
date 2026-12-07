#!/usr/bin/env bash
set -euo pipefail
# Информация о текущем учебном окружении.
printf 'Дата: %s\n' "$(date '+%Y-%m-%d %H:%M')"
printf 'Пользователь: %s\n' "$(whoami)"
printf 'Хост: %s\n' "$(hostname)"
printf 'Каталог: %s\n' "$(pwd)"
printf 'Bash: %s\n' "${BASH_VERSION:-не Bash}"
printf 'ОС:\n'
uname -s
