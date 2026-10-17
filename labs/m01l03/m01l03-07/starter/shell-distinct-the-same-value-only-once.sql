-- Shell session from the video, as a file you can run.
-- Each statement below was typed at the sqlite prompt; the commented
-- lines under it are what the database answered.
--
--   sqlite3 shop.db < shop.sql
--   sqlite3 -header -column shop.db < thisfile.sql

SELECT status FROM orders;
--   status
--   --------
--   paid
--   paid
--   refunded
--   paid
--   pending
--   paid
--   paid
--   pending
SELECT DISTINCT status FROM orders;
--   status
--   --------
--   paid
--   refunded
--   pending
SELECT COUNT(DISTINCT customer_id) FROM orders;
--   COUNT(DISTINCT customer_id)
--   ---------------------------
--   5
