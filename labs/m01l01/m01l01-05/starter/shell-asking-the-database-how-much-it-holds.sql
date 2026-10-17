-- Shell session from the video, as a file you can run.
-- Each statement below was typed at the sqlite prompt; the commented
-- lines under it are what the database answered.
--
--   sqlite3 shop.db < shop.sql
--   sqlite3 -header -column shop.db < thisfile.sql

SELECT COUNT(*) AS customers FROM customers;
--   customers
--   ---------
--   6
SELECT COUNT(*) AS orders FROM orders;
--   orders
--   ------
--   8
SELECT name, city FROM customers WHERE id = 3;
--   name      city
--   --------  ---------
--   Chen Wei  Singapore
