# m01l02-08 · Dates are text, and that is fine if you sort them

**Lesson:** [Data Types And What To Choose](https://learnsome.tech/learn/sql-course/m01l02) (lesson 1.2, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Runs, not graded

## Goal

You can choose a column type on purpose: whole numbers for money, text in a sortable date format, and a strict table when you want SQLite to reject the wrong type rather than store it.

## Files

- [`starter/shell-dates-are-text-and-that-is-fine-if-you-sort-.sql`](starter/shell-dates-are-text-and-that-is-fine-if-you-sort-.sql): the listing from the lesson
- [`starter/shop.sql`](starter/shop.sql)
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Go to the starter: `cd labs/m01l02/m01l02-08/starter`
2. Read `shell-dates-are-text-and-that-is-fine-if-you-sort-.sql`.
3. The session types these commands, in order:

   ```sh
   SELECT joined FROM customers ORDER BY joined LIMIT 3;
   SELECT date('2024-03-01', '+45 days') AS due;
   SELECT strftime('%Y', joined) AS year FROM customers LIMIT 3;
   ```
4. Run it: `sqlite3 -header -column :memory: < shell-dates-are-text-and-that-is-fine-if-you-sort-.sql` (the site loads the other `.sql` files first, in name order, into a database).
5. Check it from the repository root: `./check m01l02-08`.

## How to check

`./check m01l02-08` copies `starter/` into a scratch directory and runs `` there, the way the site's lab sandbox does: that directory is the working directory and `HOME`, `LANG=C.UTF-8`, `TZ=UTC`, a limit of 10 seconds and 256 KiB of output per stream.

It runs without a pass or fail: there is no recorded output to compare with. `./check` shows the output and the exit code.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l02) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
