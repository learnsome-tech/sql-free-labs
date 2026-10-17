# m01l03-06 · Computing a column the table does not have

**Lesson:** [The SELECT Statement And Projection](https://learnsome.tech/learn/sql-course/m01l03) (lesson 1.3, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Graded

## Goal

You can read and write a select statement, choose exactly the columns you want, name and compute new ones with aliases, remove duplicates with distinct, and say why select star belongs at a shell and not in application code.

## Files

- [`starter/shop.sql`](starter/shop.sql)
- [`starter/stock_value.sql`](starter/stock_value.sql): the listing from the lesson
- [`expected.txt`](expected.txt): the output the check compares with
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Go to the starter: `cd labs/m01l03/m01l03-06/starter`
2. Read `stock_value.sql` the way the lesson builds it:
   - Lines 1–3: multiply the price by the stock
   - Lines 4–6: the five largest
3. Run it: `sqlite3 -header -column :memory: < stock_value.sql` (the site loads the other `.sql` files first, in name order, into a database).
4. Check it from the repository root: `./check m01l03-06`.

## Expected output

```text
name             stock  stock_value_cents
---------------  -----  -----------------
Monitor 24 inch  9      170100
USB C Cable      130    156000
Silent Mouse     42     144900
Monitor 27 inch  5      139500
HDMI Cable       88     132000
```

## How to check

`./check m01l03-06` copies `starter/` into a scratch directory and runs `` there, the way the site's lab sandbox does: that directory is the working directory and `HOME`, `LANG=C.UTF-8`, `TZ=UTC`, a limit of 10 seconds and 256 KiB of output per stream.

It passes when the output matches `expected.txt` by the site's rules, within the limits. Result sets are compared row by row and cell by cell, because sqlite3 builds differ in column alignment and number printing: column widths do not matter, numbers within 0.0001 match, and an error matches when its message does. A pass here is a pass on the site.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l03) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
