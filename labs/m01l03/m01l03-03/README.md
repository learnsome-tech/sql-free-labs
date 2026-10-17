# m01l03-03 · Select star, and what it really means

**Lesson:** [The SELECT Statement And Projection](https://learnsome.tech/learn/sql-course/m01l03) (lesson 1.3, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Graded

## Goal

You can read and write a select statement, choose exactly the columns you want, name and compute new ones with aliases, remove duplicates with distinct, and say why select star belongs at a shell and not in application code.

## Files

- [`starter/everything.sql`](starter/everything.sql): the listing from the lesson
- [`starter/shop.sql`](starter/shop.sql)
- [`expected.txt`](expected.txt): the output the check compares with
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Go to the starter: `cd labs/m01l03/m01l03-03/starter`
2. Read `everything.sql`.
3. Run it: `sqlite3 -header -column :memory: < everything.sql` (the site loads the other `.sql` files first, in name order, into a database).
4. Check it from the repository root: `./check m01l03-03`.

## Expected output

```text
id  name          city       country  joined
--  ------------  ---------  -------  ----------
1   Ada Okafor    Lagos      NG       2023-01-14
2   Bruno Silva   Lisbon     PT       2023-03-02
3   Chen Wei      Singapore  SG       2023-06-19
4   Dita Kovac    Zagreb     HR       2024-02-08
5   Eli Hassan    Cairo      EG       2024-05-30
6   Nadia Rahman  Dhaka      BD       2024-11-11
```

## How to check

`./check m01l03-03` copies `starter/` into a scratch directory and runs `` there, the way the site's lab sandbox does: that directory is the working directory and `HOME`, `LANG=C.UTF-8`, `TZ=UTC`, a limit of 10 seconds and 256 KiB of output per stream.

It passes when the output matches `expected.txt` by the site's rules, within the limits. Result sets are compared row by row and cell by cell, because sqlite3 builds differ in column alignment and number printing: column widths do not matter, numbers within 0.0001 match, and an error matches when its message does. A pass here is a pass on the site.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l03) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
