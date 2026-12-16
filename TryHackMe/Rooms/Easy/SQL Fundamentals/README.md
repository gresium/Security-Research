# SQL Fundamentals

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

How relational tables are queried with SQL: selecting columns, filtering rows, sorting results, and combining data. The focus is on understanding query structure used by applications and analysts.

## Tools

- **Room's SQL interface/database:** run the exercises against the provided dataset.
- **SQL editor/terminal shown by TryHackMe:** use it to submit and inspect queries.

## Step-by-step workflow

1. Inspect the supplied schema and identify each table's columns and likely primary/foreign keys.
2. Retrieve all rows from a named table with `SELECT * FROM <table>;`. Replace placeholders with the task's actual table name.
3. Select only required fields: `SELECT <column1>, <column2> FROM <table>;`.
4. Filter rows using `WHERE`, for example `SELECT * FROM <table> WHERE <column> = '<value>';`. Use `AND`/`OR` carefully and quote text values.
5. Sort or limit results with `ORDER BY <column> ASC` and `LIMIT <number>` if the room's database supports those clauses.
6. Use aggregate functions such as `COUNT(*)`, and group results with `GROUP BY` when a task asks for counts by category.
7. Join related tables using the matching key: `SELECT ... FROM A JOIN B ON A.<key> = B.<key>;`.
8. Run each task query, check the returned rows, then submit the answer. Keep SQL injection testing for the separate authorized web-app rooms.

## Reference

[TryHackMe: SQL Fundamentals](https://tryhackme.com/room/sqlfundamentals)