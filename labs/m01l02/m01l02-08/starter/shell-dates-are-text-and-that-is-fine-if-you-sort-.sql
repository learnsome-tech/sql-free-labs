-- Shell session from the video, as a file you can run.
-- Each statement below was typed at the sqlite prompt; the commented
-- lines under it are what the database answered.
--
--   sqlite3 shop.db < shop.sql
--   sqlite3 -header -column shop.db < thisfile.sql

SELECT joined FROM customers ORDER BY joined LIMIT 3;
--   joined
--   ----------
--   2023-01-14
--   2023-03-02
--   2023-06-19
SELECT date('2024-03-01', '+45 days') AS due;
--   due
--   ----------
--   2024-04-15
SELECT strftime('%Y', joined) AS year FROM customers LIMIT 3;
--   year
--   ----
--   2023
--   2023
--   2023
