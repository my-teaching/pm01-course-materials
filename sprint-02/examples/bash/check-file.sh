#!/usr/bin/env bash
if [[ $# -ne 1 ]]; then
  printf 'Usage: %s FILE\n' "$0" >&2; exit 2
fi
if [[ -f "$1" && -r "$1" ]]; then
  printf 'OK: %s\n' "$1"; exit 0
else
  printf 'ERROR: %s\n' "$1" >&2; exit 1
fi
