#!/usr/bin/env bash
count_lines() {
  local count=0 line
  while IFS= read -r line || [[ -n "$line" ]]; do
    count=$((count+1))
  done < "$1"
  printf '%s\n' "$count"
}
if [[ $# -eq 1 && -f "$1" && -r "$1" ]]; then
  count_lines "$1"
else
  printf 'Specify a readable file\n' >&2; exit 1
fi
