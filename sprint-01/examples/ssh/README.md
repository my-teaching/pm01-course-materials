# SSH, SFTP и GitHub CLI: три операционные системы

Здесь приведены **локальные** команды для Windows, Linux, macOS и команды внутри **Codespace**. В обычной учебной задаче S1-01 допускается демонстрация без настройки личного SSH-ключа.

## Проверка установленного CLI на локальном компьютере

- Windows: откройте PowerShell.
- Linux: откройте Terminal.
- macOS: откройте Terminal.

На любой из систем:

```text
gh --version
gh auth login
gh codespace list
```

Список Codespaces показывает фактические имена; ниже `ИМЯ_CODESPACE` — обозначение, не буквальная строка.

## Копирование файла локальный ПК → Codespace → локальный ПК

Сначала в **локальной** папке создайте файл `sample.txt`:

Windows PowerShell:

```powershell
'Это локальный файл Windows' | Set-Content -Encoding utf8 sample.txt
```

Linux/macOS:

```bash
printf 'Это локальный файл\n' > sample.txt
```

На всех системах после этого:

```text
gh codespace cp -c ИМЯ_CODESPACE sample.txt remote:
gh codespace cp -c ИМЯ_CODESPACE remote:sample.txt ./received.txt
```

Сравните файл до и после. `gh codespace cp` не создаёт Git-коммит: для сдачи результата в репозиторий используйте `git add`, `git commit`, `git push`.

## SSH-ключи для GitHub

Подробная инструкция: [раздел 05](../../05-ssh-https-sftp.md). Проверяйте существующие ключи перед созданием; никогда не публикуйте закрытый ключ. На GitHub может использоваться HTTPS без собственных SSH-ключей.

## Учебная передача по SFTP в Codespace

Если преподаватель разрешил дополнительный профиль стенда:

```bash
docker compose --profile sftp-demo up -d --build sftp
printf 'hello from codespace\n' > sample.txt
sftp -P 2222 demo@127.0.0.1
```

Внутри клиентской программы SFTP:

```text
put sample.txt
get sample.txt received.txt
ls
bye
```

Сверьте отпечаток SSH host key с предоставленным преподавателем, затем в обычном Linux-терминале проверьте:

```bash
cmp sample.txt received.txt && echo OK
docker compose --profile sftp-demo stop sftp
```

**Различайте:** `ssh` для защищённого удалённого терминала; `sftp` для файлов по SSH; FTP без TLS не защищает учётные данные; `gh codespace cp` для копирования между локальным ПК и Codespace; Git для истории версий.
