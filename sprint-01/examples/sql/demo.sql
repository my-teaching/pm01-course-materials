-- Отдельная таблица, не связанная с API нашего стенда.
CREATE TABLE IF NOT EXISTS demo_tickets (
  id BIGSERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  unit_code TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'open'
);

INSERT INTO demo_tickets (title, unit_code, status) VALUES
('Учебная проверка принтера', 'TS-11', 'open'),
('Учебная проверка терминала', 'LT-21', 'open');

SELECT * FROM demo_tickets ORDER BY id;
SELECT unit_code, count(*) FROM demo_tickets GROUP BY unit_code;

-- Демонстрация транзакции: изменения отменяются.
BEGIN;
UPDATE demo_tickets SET status='resolved' WHERE unit_code='TS-11';
SELECT * FROM demo_tickets WHERE unit_code='TS-11';
ROLLBACK;

SELECT * FROM demo_tickets WHERE unit_code='TS-11';
