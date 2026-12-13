-- Запросы к РЕАЛЬНОЙ таблице tickets учебного стенда.
-- Только SELECT, чтобы случайно не изменить выполнение задания.
SELECT count(*) AS total FROM tickets;
SELECT company, variant, count(*) AS amount FROM tickets GROUP BY company, variant ORDER BY company, variant;
SELECT id, company, variant, unit_code, title, status FROM tickets ORDER BY id DESC LIMIT 10;
-- Подставьте свой code: например TS-11, LT-23 или SP-34.
SELECT id, unit_code, title, status FROM tickets WHERE unit_code = 'TS-11' ORDER BY id DESC LIMIT 5;
