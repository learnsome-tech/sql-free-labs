-- Shell session from the video, as a file you can run.
-- Each statement below was typed at the sqlite prompt; the commented
-- lines under it are what the database answered.
--
--   sqlite3 shop.db < shop.sql
--   sqlite3 -header -column shop.db < thisfile.sql

SELECT typeof(id), typeof(name) FROM products LIMIT 1;
--   typeof(id)  typeof(name)
--   ----------  ------------
--   integer     text
SELECT typeof(manager_id) FROM employees WHERE id = 1;
--   typeof(manager_id)
--   ------------------
--   null
SELECT typeof(price_cents / 100.0) FROM products LIMIT 1;
--   typeof(price_cents / 100.0)
--   ---------------------------
--   real
