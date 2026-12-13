#!/usr/bin/env bash
# Первый аргумент — путь. Отдельный код 2 помогает отличить ошибку вызова.
if [[ $# -ne 1 ]]; then
  printf 'Usage: %s FILE\n' "$0" >&2
  exit 2
fi

if [[ -f "$1" && -r "$1" ]]; then
  printf 'OK: %s\n' "$1"
  exit 0
fi

# Диагностика останется видна, даже если обычный вывод направлен в файл.
printf 'ERROR: %s\n' "$1" >&2
exit 1
