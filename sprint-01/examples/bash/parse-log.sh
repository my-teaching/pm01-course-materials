#!/usr/bin/env bash
set -euo pipefail
# Обрабатываем только тестовый лог из своей папки.
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
logfile="${1:-$script_dir/sample.log}"
if [[ ! -r "$logfile" ]]; then
  echo "Нет доступа к файлу: $logfile" >&2
  exit 1
fi
printf 'WARN: '
grep -c ' WARN ' "$logfile" || true
printf 'ERROR: '
grep -c ' ERROR ' "$logfile" || true
printf 'Все строки с ошибками:\n'
grep -E ' (WARN|ERROR) ' "$logfile" || true
