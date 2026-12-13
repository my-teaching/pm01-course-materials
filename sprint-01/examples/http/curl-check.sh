#!/usr/bin/env bash
set -euo pipefail
# Только чтение API. Ничего не создаёт и не изменяет.
base="${1:-http://127.0.0.1:8080}"
for path in /api/health /api/info /api/tickets; do
  printf '\nПроверяем %s\n' "$path"
  curl --connect-timeout 3 --max-time 10 -sS -i "${base}${path}"
  printf '\n'
done
