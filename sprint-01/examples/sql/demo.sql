-- Запускайте в одной сессии psql. Временная таблица видна только этой сессии.
BEGIN;
CREATE TEMP TABLE demo_tickets (
  id BIGSERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  unit_code TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'open'
);

INSERT INTO demo_tickets (title, unit_code) VALUES
  ('Учебная проверка принтера', 'TS-11'),
  ('Учебная проверка терминала', 'LT-21');

SELECT * FROM demo_tickets ORDER BY id;
SELECT unit_code, count(*) FROM demo_tickets GROUP BY unit_code ORDER BY unit_code;

-- Предскажите статус первой заявки после UPDATE и после возврата к этой точке.
SAVEPOINT before_status;
UPDATE demo_tickets SET status = 'resolved' WHERE unit_code = 'TS-11';
SELECT title, status FROM demo_tickets WHERE unit_code = 'TS-11';

ROLLBACK TO SAVEPOINT before_status;
SELECT title, status FROM demo_tickets WHERE unit_code = 'TS-11';

-- Отменяем весь опыт, включая создание таблицы. Можно повторить с начала.
ROLLBACK;
