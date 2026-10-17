# m01l01-05 · Asking the database how much it holds

**Lesson:** [Why Tables And Relations Beat Files](https://learnsome.tech/learn/sql-course/m01l01) (lesson 1.1, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Runs, not graded

## Goal

You can say what a relational database is, name the three things a flat file cannot do for you, and show a database refusing to store a row that points at a customer who does not exist.

## Files

- [`starter/shell-asking-the-database-how-much-it-holds.sql`](starter/shell-asking-the-database-how-much-it-holds.sql): the listing from the lesson
- [`starter/shop.sql`](starter/shop.sql)
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Go to the starter: `cd labs/m01l01/m01l01-05/starter`
2. Read `shell-asking-the-database-how-much-it-holds.sql`.
3. The session types these commands, in order:

   ```sh
   SELECT COUNT(*) AS customers FROM customers;
   SELECT COUNT(*) AS orders FROM orders;
   SELECT name, city FROM customers WHERE id = 3;
   ```
4. Run it: `sqlite3 -header -column :memory: < shell-asking-the-database-how-much-it-holds.sql` (the site loads the other `.sql` files first, in name order, into a database).
5. Check it from the repository root: `./check m01l01-05`.

## How to check

`./check m01l01-05` copies `starter/` into a scratch directory and runs `` there, the way the site's lab sandbox does: that directory is the working directory and `HOME`, `LANG=C.UTF-8`, `TZ=UTC`, a limit of 10 seconds and 256 KiB of output per stream.

It runs without a pass or fail: there is no recorded output to compare with. `./check` shows the output and the exit code.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l01) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
