# m01l02-02 · The products table, and why each type was chosen

**Lesson:** [Data Types And What To Choose](https://learnsome.tech/learn/sql-course/m01l02) (lesson 1.2, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Read along

## Goal

You can choose a column type on purpose: whole numbers for money, text in a sortable date format, and a strict table when you want SQLite to reject the wrong type rather than store it.

## Files

- [`starter/shop.sql`](starter/shop.sql): the listing from the lesson
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Read `starter/shop.sql` alongside the lesson.
2. Follow it the way the lesson builds it:
   - Lines 1–3: a name is text
   - Lines 4–5: the price is an integer
   - Lines 6–7: the stock column
3. Notes from the lesson:
   - Line 5: price_cents, not price: the name says which unit it is in

## How to check

**Read along.** It is a listing to read alongside the lesson, not a program to run.

There is nothing to check: `./check m01l02-02` says so and moves on.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l02) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
