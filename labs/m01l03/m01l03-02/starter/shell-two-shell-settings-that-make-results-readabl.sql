-- Shell session from the video, as a file you can run.
-- Each statement below was typed at the sqlite prompt; the commented
-- lines under it are what the database answered.
--
--   sqlite3 shop.db < shop.sql
--   sqlite3 -header -column shop.db < thisfile.sql

.mode list
SELECT * FROM categories;
--   id|name
--   1|Keyboards
--   2|Mice
--   3|Monitors
--   4|Cables
.mode column
SELECT * FROM categories;
--   id  name
--   --  ---------
--   1   Keyboards
--   2   Mice
--   3   Monitors
--   4   Cables
