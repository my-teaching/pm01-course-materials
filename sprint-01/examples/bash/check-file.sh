#!/usr/bin/env bash
set -euo pipefail
# Файл передаём как первый аргумент скрипта.
if [[ $# -ne 1 ]]; then
  printf 'Использование: bash check-file.sh ПУТЬ\n' >&2
  exit 2
fi
path="$1"
if [[ -f "$path" ]]; then
  printf 'Файл найден: %s\n' "$path"
else
  printf 'Файл отсутствует: %s\n' "$path"
  exit 1
fi
