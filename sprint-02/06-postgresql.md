# 06. PostgreSQL: роли и привилегии

СУБД проверяет полномочия при обращении к объекту. Роль с LOGIN может подключаться, NOLOGIN удобно использовать как набор прав. Роль-владелец управляет объектом; суперпользователь обходит обычные ограничения, поэтому тестировать под ним недостаточно. В учебном Compose labuser — bootstrap-администратор, не production-роль.

![Ролевая модель](assets/pg-roles.svg)

Уровни: база (CONNECT), схема (USAGE для обращения к объектам, CREATE для создания), таблица (SELECT, INSERT, UPDATE, DELETE), последовательность (USAGE при nextval). Выдача SELECT таблице не заменяет USAGE схемы. PUBLIC — все роли, не отдельный пользователь. `GRANT role TO role` выдаёт членство; `GRANT SELECT ON ...` выдаёт право на объект. `REVOKE` снимает конкретный grant; доступ может сохраниться через другую роль или PUBLIC. `SET ROLE` переключает текущую роль для проверки, `RESET ROLE` возвращает исходную. Это не проверка пароля. RLS — отдельная политика на строки.

## Демонстрация на новой схеме s2_demo

Используйте только личную учебную базу. В psql под labuser выполните один раз (если схема/роли существуют — не перезаписывайте без проверки). В S2-02 требуются свои объекты и имена ролей из стенда, здесь независимый пример.

```sql
CREATE SCHEMA s2_demo;
CREATE TABLE s2_demo.records (id integer PRIMARY KEY, title text);
INSERT INTO s2_demo.records VALUES (1,'demo');
CREATE ROLE demo_reader NOLOGIN;
CREATE ROLE demo_editor NOLOGIN;
GRANT USAGE ON SCHEMA s2_demo TO demo_reader, demo_editor;
GRANT SELECT ON s2_demo.records TO demo_reader;
GRANT SELECT, INSERT, UPDATE ON s2_demo.records TO demo_editor;
```

Проверьте `\du`, `\dn+`, `\dp s2_demo.records`. Не используйте `GRANT ALL` для обхода отказов.

```sql
SET ROLE demo_reader;
SELECT * FROM s2_demo.records;
INSERT INTO s2_demo.records VALUES (2,'denied');
RESET ROLE;
```

В режиме autocommit INSERT получает permission denied, SELECT работает. Для редактора:

```sql
BEGIN;
SET LOCAL ROLE demo_editor;
INSERT INTO s2_demo.records VALUES (2,'allowed');
UPDATE s2_demo.records SET title='changed' WHERE id=2;
ROLLBACK;
```

Отдельно проверьте DELETE в транзакции, после ошибки — `ROLLBACK`. С `SET LOCAL ROLE` роль сбрасывается при завершении транзакции. Не меняйте реальные записи. Матрица можно проверить так:

```sql
SELECT role_name, action,
       has_table_privilege(role_name, 's2_demo.records', action) AS allowed
FROM (VALUES ('demo_reader'),('demo_editor')) r(role_name)
CROSS JOIN (VALUES ('SELECT'),('INSERT'),('UPDATE'),('DELETE')) a(action);
```

Читатель: true только SELECT. Редактор: true SELECT, INSERT, UPDATE. Для примера временного отзыва: `REVOKE UPDATE ON s2_demo.records FROM demo_editor;` и повторная проверка; затем восстановите правило `GRANT UPDATE ...`. Для воспроизводимости сохраняйте SQL. Файлы в `/docker-entrypoint-initdb.d` исполняются при первичной инициализации пустого тома, а не при каждом запуске. Для S2 применяется отдельная SQL-подготовка к уже существующей БД, удалять том не нужно.

[PostgreSQL 16: роли](https://www.postgresql.org/docs/16/user-manag.html), [GRANT](https://www.postgresql.org/docs/16/sql-grant.html), [Docker Hub](https://hub.docker.com/_/postgres), [официальная загрузка](https://www.postgresql.org/download/). Устанавливать локальную БД для основного стенда не нужно. [Тренажёр SQL-доступа](trainers/postgresql.html)
