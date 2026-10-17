# m01l02-07 · A strict table refuses it

**Lesson:** [Data Types And What To Choose](https://learnsome.tech/learn/sql-course/m01l02) (lesson 1.2, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Graded

## Goal

You can choose a column type on purpose: whole numbers for money, text in a sortable date format, and a strict table when you want SQLite to reject the wrong type rather than store it.

## Files

- [`starter/shop.sql`](starter/shop.sql)
- [`starter/strict.sql`](starter/strict.sql): the listing from the lesson
- [`expected.txt`](expected.txt): the output the check compares with
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Go to the starter: `cd labs/m01l02/m01l02-07/starter`
2. Read `strict.sql`.
3. Notes from the lesson:
   - Line 1: STRICT: every value must match the column's declared type
4. Run it: `sqlite3 -header -column :memory: < strict.sql` (the site loads the other `.sql` files first, in name order, into a database).
5. Check it from the repository root: `./check m01l02-07`.

## Expected output

```text
Runtime error near line 3: cannot store TEXT value in INTEGER column tight.n (19)
```

## How to check

`./check m01l02-07` copies `starter/` into a scratch directory and runs `` there, the way the site's lab sandbox does: that directory is the working directory and `HOME`, `LANG=C.UTF-8`, `TZ=UTC`, a limit of 10 seconds and 256 KiB of output per stream.

It passes when the output matches `expected.txt` by the site's rules, within the limits. Result sets are compared row by row and cell by cell, because sqlite3 builds differ in column alignment and number printing: column widths do not matter, numbers within 0.0001 match, and an error matches when its message does. A pass here is a pass on the site.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l02) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
