#!/usr/bin/env bash
set -euo pipefail
# Первая команда и путь, где мы работаем.
printf 'Привет из Bash!\n'
printf 'Пользователь: %s\n' "$(whoami)"
printf 'Каталог: %s\n' "$(pwd)"
