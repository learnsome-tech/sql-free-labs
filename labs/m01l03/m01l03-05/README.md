# m01l03-05 · Aliases: naming the column in the answer

**Lesson:** [The SELECT Statement And Projection](https://learnsome.tech/learn/sql-course/m01l03) (lesson 1.3, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Runs, not graded

## Goal

You can read and write a select statement, choose exactly the columns you want, name and compute new ones with aliases, remove duplicates with distinct, and say why select star belongs at a shell and not in application code.

## Files

- [`starter/shell-aliases-naming-the-column-in-the-answer.sql`](starter/shell-aliases-naming-the-column-in-the-answer.sql): the listing from the lesson
- [`starter/shop.sql`](starter/shop.sql)
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Go to the starter: `cd labs/m01l03/m01l03-05/starter`
2. Read `shell-aliases-naming-the-column-in-the-answer.sql`.
3. The session types these commands, in order:

   ```sh
   SELECT name AS product FROM products LIMIT 2;
   SELECT price_cents / 100.0 AS price FROM products LIMIT 2;
   SELECT price_cents / 100.0 FROM products LIMIT 2;
   ```
4. Run it: `sqlite3 -header -column :memory: < shell-aliases-naming-the-column-in-the-answer.sql` (the site loads the other `.sql` files first, in name order, into a database).
5. Check it from the repository root: `./check m01l03-05`.

## How to check

`./check m01l03-05` copies `starter/` into a scratch directory and runs `` there, the way the site's lab sandbox does: that directory is the working directory and `HOME`, `LANG=C.UTF-8`, `TZ=UTC`, a limit of 10 seconds and 256 KiB of output per stream.

It runs without a pass or fail: there is no recorded output to compare with. `./check` shows the output and the exit code.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l03) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
