# Безопасная мини-лаборатория Git

Для тренировки вне основного стенда:

```bash
mkdir -p ~/pm01-git-demo
cd ~/pm01-git-demo
git init
git config user.name 'Учебный пользователь'
git config user.email 'student@example.invalid'
printf 'Состояние A\n' > state.txt
git add state.txt
git commit -m 'Первое учебное состояние'
printf 'Состояние B\n' >> state.txt
git status
git diff
git add state.txt
git commit -m 'Добавил второе состояние'
git log --oneline
```

Это локальный учебный репозиторий без удалённого GitHub. Адрес `.invalid` намеренно вымышленный; для реальных коммитов вашего проекта используйте свои настройки. Сравните коммиты `git show` и объясните отличие коммита от передачи данных через `push`.
