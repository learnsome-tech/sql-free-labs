-- Shell session from the video, as a file you can run.
-- Each statement below was typed at the sqlite prompt; the commented
-- lines under it are what the database answered.
--
--   sqlite3 shop.db < shop.sql
--   sqlite3 -header -column shop.db < thisfile.sql

SELECT name AS product FROM products LIMIT 2;
--   product
--   ---------------
--   Tenkey Keyboard
--   Split Keyboard
SELECT price_cents / 100.0 AS price FROM products LIMIT 2;
--   price
--   -----
--   89.0
--   215.0
SELECT price_cents / 100.0 FROM products LIMIT 2;
--   price_cents / 100.0
--   -------------------
--   89.0
--   215.0
