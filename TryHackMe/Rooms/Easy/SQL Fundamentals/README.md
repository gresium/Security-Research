# SQL Fundamentals

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does a joined report double the revenue?**

## Evidence review

1. Write down what one row means in each table. An order can have multiple items. Joining them changes the result to one row per matching item.
2. Compare row count with distinct order count at each stage. Calculate the expected sum by hand on a tiny fixture containing repeated order values. Equal amounts can belong to different orders.

## Why a total doubled

> **Illustrative evidence** · An order worth 40 has two line items. Joining orders to items produces two rows containing 40.

1. Write the joined rows as (order 7, line A, 40) and (order 7, line B, 40). Identify what one row represents before summing.
2. Compute COUNT(*) and COUNT(DISTINCT order_id). Their difference reveals that one order contributes more than once.
3. Aggregate items per order before joining to order totals. Repeat with two independent orders worth 40 each to catch incorrect deduplication by amount.

**Interpretation** — The original order contributes 40. Two separate orders contribute 80. SUM(DISTINCT amount) would incorrectly merge equal-valued orders.

## Assessment

> **Potential impact** · An apparently valid query can overstate revenue and distort reconciliation.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Aggregate line items at order level before joining to order-level totals. |

## Retest

Use two orders worth 40 each with one containing two lines. The final revenue must remain 80.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

**Estimated time:** 120 minutes

## Overview

This beginner room covers database terminology and types before introducing SQL. Its tasks move through database and table statements, CRUD operations, clauses, operators, and functions. The examples below are syntax reminders; use the schema and exact values provided by each room question.

## Tools and environment

- The SQL interface/database provided by the room.
- No external database client is needed unless the room explicitly asks for one.

## Task-by-task workflow

### 1. Introduction

Review what a database stores and how a DBMS manages it. SQL is the language used to query and modify relational database data. The room is suitable for beginners; Linux fundamentals are helpful but not required.

### 2. Databases 101

Identify the difference between a database, a table, a row/record, and a column/field. Use the room’s descriptions to distinguish relational databases from other database types; do not assume every database uses SQL.

### 3. SQL

Understand the basic query shape:

```sql
SELECT column_name
FROM table_name;
```

Use `SELECT *` only when the question asks for all columns. Match table and column names exactly as shown in the room.

### 4. Database and table statements

Follow the task’s database and table examples. Common operations include selecting a database, listing tables, and describing a table’s columns. Use the syntax and DBMS specified by the lesson because commands differ between database systems.

### 5. CRUD operations

CRUD means Create, Read, Update, and Delete. In SQL these commonly map to `INSERT`, `SELECT`, `UPDATE`, and `DELETE`. Read the target table and `WHERE` condition carefully before any update or delete in a lab exercise.

### 6. Clauses

Apply clauses in the order and combination requested:

```sql
SELECT column_name
FROM table_name
WHERE condition
ORDER BY column_name ASC
LIMIT 10;
```

`WHERE` filters rows, `ORDER BY` sorts results, and `LIMIT` caps returned rows where supported.

### 7. Operators

Use comparison operators such as `=`, `!=`, `>`, and `<`, and combine conditions with `AND`, `OR`, or `NOT`. Parenthesize mixed conditions so the intended logic is unambiguous. Quote text values and leave numeric values unquoted when appropriate.

### 8. Functions

Use the function required by the question. Common examples include `COUNT(*)`, `SUM(column)`, `AVG(column)`, `MIN(column)`, and `MAX(column)`. When grouping results, include the non-aggregated selected columns in `GROUP BY`.

### 9. Conclusion

Check the returned rows before submitting an answer. Keep the exact query and relevant output as evidence. Treat SQL modification statements as lab-only operations.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
