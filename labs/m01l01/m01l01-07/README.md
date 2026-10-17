# m01l01-07 · The database refuses a pointer that dangles

**Lesson:** [Why Tables And Relations Beat Files](https://learnsome.tech/learn/sql-course/m01l01) (lesson 1.1, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Graded

## Goal

You can say what a relational database is, name the three things a flat file cannot do for you, and show a database refusing to store a row that points at a customer who does not exist.

## Files

- [`starter/dangling.sql`](starter/dangling.sql): the listing from the lesson
- [`starter/shop.sql`](starter/shop.sql)
- [`expected.txt`](expected.txt): the output the check compares with
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Go to the starter: `cd labs/m01l01/m01l01-07/starter`
2. Read `dangling.sql`.
3. Notes from the lesson:
   - Line 1: SQLite only enforces foreign keys when you ask; PostgreSQL always does
4. Run it: `sqlite3 -header -column :memory: < dangling.sql` (the site loads the other `.sql` files first, in name order, into a database).
5. Check it from the repository root: `./check m01l01-07`.

## Expected output

```text
Runtime error near line 3: FOREIGN KEY constraint failed (19)
```

## How to check

`./check m01l01-07` copies `starter/` into a scratch directory and runs `` there, the way the site's lab sandbox does: that directory is the working directory and `HOME`, `LANG=C.UTF-8`, `TZ=UTC`, a limit of 10 seconds and 256 KiB of output per stream.

It passes when the output matches `expected.txt` by the site's rules, within the limits. Result sets are compared row by row and cell by cell, because sqlite3 builds differ in column alignment and number printing: column widths do not matter, numbers within 0.0001 match, and an error matches when its message does. A pass here is a pass on the site.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l01) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
