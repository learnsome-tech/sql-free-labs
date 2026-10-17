# m01l02-04 · Why money is never a floating point number

**Lesson:** [Data Types And What To Choose](https://learnsome.tech/learn/sql-course/m01l02) (lesson 1.2, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Graded

## Goal

You can choose a column type on purpose: whole numbers for money, text in a sortable date format, and a strict table when you want SQLite to reject the wrong type rather than store it.

## Files

- [`starter/money.sql`](starter/money.sql): the listing from the lesson
- [`starter/shop.sql`](starter/shop.sql)
- [`expected.txt`](expected.txt): the output the check compares with
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Go to the starter: `cd labs/m01l02/m01l02-04/starter`
2. Read `money.sql` the way the lesson builds it:
   - Lines 1–2: add nought point one
   - Lines 3–5: a basket in whole cents
3. Run it: `sqlite3 -header -column :memory: < money.sql` (the site loads the other `.sql` files first, in name order, into a database).
4. Check it from the repository root: `./check m01l02-04`.

## Expected output

```text
sum  looks_equal
---  -----------
0.3  0
total_cents  display
-----------  -------
2825         28.25
```

## How to check

`./check m01l02-04` copies `starter/` into a scratch directory and runs `` there, the way the site's lab sandbox does: that directory is the working directory and `HOME`, `LANG=C.UTF-8`, `TZ=UTC`, a limit of 10 seconds and 256 KiB of output per stream.

It passes when the output matches `expected.txt` by the site's rules, within the limits. Result sets are compared row by row and cell by cell, because sqlite3 builds differ in column alignment and number printing: column widths do not matter, numbers within 0.0001 match, and an error matches when its message does. A pass here is a pass on the site.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l02) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
