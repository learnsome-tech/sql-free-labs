# m01l02-09 · The same table in PostgreSQL

**Lesson:** [Data Types And What To Choose](https://learnsome.tech/learn/sql-course/m01l02) (lesson 1.2, module 1: Relational Databases And Simple Queries) · Free  
**Check:** Read along

## Goal

You can choose a column type on purpose: whole numbers for money, text in a sortable date format, and a strict table when you want SQLite to reject the wrong type rather than store it.

## Files

- [`starter/products-postgres.sql`](starter/products-postgres.sql): the listing from the lesson
- [`check.json`](check.json): how `./check` runs and checks this lab

## Steps

1. Read `starter/products-postgres.sql` alongside the lesson.
2. Follow it the way the lesson builds it:
   - Lines 1–2: generated always as identity
   - Lines 3–6: the middle is identical
   - Lines 7–9: two types SQLite has not got
3. Notes from the lesson:
   - Line 7: DATE is a real type here: it sorts, subtracts and validates itself

## How to check

**Read along.** It is a listing to read alongside the lesson, not a program to run.

There is nothing to check: `./check m01l02-09` says so and moves on.

---

[Open the lesson on LearnSome.tech](https://learnsome.tech/learn/sql-course/m01l02) · [All labs of this lesson](../README.md) · [Course README](../../../README.md)
