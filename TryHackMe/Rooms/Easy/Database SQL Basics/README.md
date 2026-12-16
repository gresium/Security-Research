# Database SQL Basics

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Database SQL Basics](https://tryhackme.com/room/databasesqlbasics)

## What you learn

This beginner room uses a small-business dataset to explain databases, tables, rows, columns, and SQL. Its practical focus is writing a first query to retrieve useful information from structured records.

## Tools

- The interactive SQL workspace provided in the room
- SQL query editor and the room's sample database

## Room workflow

1. Complete the database introduction and identify why structured records are easier to search and manage than separate files.
2. In the table task, distinguish a table from a row (one record) and a column (one attribute). Use the cafe/order example from the room to keep those concepts concrete.
3. In **Writing Your First SQL Query**, inspect the available table and column names shown by the workspace.
4. Use a basic `SELECT` query to retrieve the requested columns from the correct table, for example `SELECT column_name FROM table_name;`. Use `SELECT *` only when you need to inspect all fields.
5. Add the requested filter or sort only if the task asks for it, and verify the result against the displayed rows before answering.
6. Distinguish this SQL learning exercise from SQL injection: enter valid SQL in the room's query workspace; do not test injection against unrelated applications.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/databasesqlbasics)
- [TryHackMe Software Basics module](https://tryhackme.com/module/software-basics)