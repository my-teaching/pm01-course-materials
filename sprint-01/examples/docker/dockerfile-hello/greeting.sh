#!/bin/sh
set -eu
printf 'ПМ.01: мой первый образ Docker\n'
printf 'Рабочая папка контейнера: '
pwd
printf 'Файл программы внутри образа:\n'
ls -l /work/greeting.sh
