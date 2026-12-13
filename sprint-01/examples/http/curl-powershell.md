# Один запрос в Windows PowerShell и Linux Codespaces

**Основной путь для всех студентов:** выполнить `curl` внутри **Linux Codespace**, независимо от локальной ОС.

```bash
curl -i http://127.0.0.1:8080/api/health
```

Если хотите проверить **с локального Windows**, сначала сделайте локальный туннель (`gh codespace ports forward 8080:8080 -c ИМЯ_CODESPACE`) и только тогда в **PowerShell**:

```powershell
curl.exe -i http://127.0.0.1:8080/api/health
```

Для POST надёжно используйте файл JSON (код подразделения измените на свой):

```powershell
$json = '{"title":"Проверка принтера","unit_code":"TS-11","category":"Оборудование","priority":"normal"}'
[System.IO.File]::WriteAllText((Join-Path (Get-Location) 'request.json'), $json, [System.Text.UTF8Encoding]::new($false))
curl.exe -i -X POST http://127.0.0.1:8080/api/tickets -H "Content-Type: application/json" --data-binary "@request.json"
```

Для Linux/macOS при работающем туннеле подходит Bash-синтаксис POST из [главы 11](../../12-api-clients.md). Помните: `127.0.0.1` в локальном терминале без туннеля указывает **на локальный ПК**, не на Codespace.
