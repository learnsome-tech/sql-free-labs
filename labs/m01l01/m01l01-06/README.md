# m01l01-06 · The question the file could not answer

**Lesson:** [Why Tables And Relations Beat Files](https://learnsome.tech/learn/sql-course/m01l01) (lesson 1.1, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Graded

## Goal

You can say what a relational database is, name the three things a flat file cannot do for you, and show a database refusing to store a row that points at a customer who does not exist.

## Files

- [`starter/per_customer.sql`](starter/per_customer.sql): the listing from the lesson
- [`starter/shop.sql`](starter/shop.sql)
- [`expected.txt`](expected.txt): the output the check compares with
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Go to the starter: `cd labs/m01l01/m01l01-06/starter`
2. Read `per_customer.sql` the way the lesson builds it:
   - Lines 1–2: the name and a count
   - Lines 3–4: both tables
   - Lines 5–6: one row per customer
3. Run it: `sqlite3 -header -column :memory: < per_customer.sql` (the site loads the other `.sql` files first, in name order, into a database).
4. Check it from the repository root: `./check m01l01-06`.

## Expected output

```text
name          orders
------------  ------
Ada Okafor    2
Chen Wei      2
Eli Hassan    2
Bruno Silva   1
Dita Kovac    1
Nadia Rahman  0
```

## How to check

`./check m01l01-06` copies `starter/` into a scratch directory and runs `` there, the way the site's lab sandbox does: that directory is the working directory and `HOME`, `LANG=C.UTF-8`, `TZ=UTC`, a limit of 10 seconds and 256 KiB of output per stream.

It passes when the output matches `expected.txt` by the site's rules, within the limits. Result sets are compared row by row and cell by cell, because sqlite3 builds differ in column alignment and number printing: column widths do not matter, numbers within 0.0001 match, and an error matches when its message does. A pass here is a pass on the site.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l01) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
