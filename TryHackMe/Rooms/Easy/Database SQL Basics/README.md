# Database SQL Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How many tickets actually have an assigned agent?**

## Evidence review

1. Inspect the schema and identify nullable columns. Distinguish a missing value from an empty string or a literal label such as unknown.
2. Calculate total rows, non-null assignments and distinct agents separately. A single agent can own several tickets, so these measures answer different operational questions.

## Counting missing values

> **Illustrative evidence** · A table has three tickets. Two have an assigned agent and one has NULL.

1. Use a scratch table or a CTE containing `('A'), ('B'), (NULL)` as three agent values. NULL represents missing data.
2. Run `WITH tickets(agent) AS (VALUES ('A'),('B'),(NULL)) SELECT COUNT(*), COUNT(agent) FROM tickets` in SQLite. Compare the two columns.
3. Replace NULL with an empty string in the example. The field now has a stored value even though the display looks blank.

**Interpretation** — Expect 3 and 2 initially, then 3 and 3. The difference counts missing values only when missing entries are stored as NULL.

## Assessment

> **Potential impact** · A staffing dashboard can undercount unresolved work by excluding unassigned rows.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Define missing values consistently and publish assigned and unassigned totals together. |

## Retest

Check three tickets with one repeated agent and one missing assignment. Expect three tickets, two assignments and one distinct agent.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces relational databases, tables, rows, columns, and the SQL statements used to retrieve and manage data. It builds the foundation for understanding how applications query databases and how insecure queries can be abused.

## Query workflow
1. **Map the schema.** Identify database, table, columns, data types, primary keys, and relationships from the room's example.
2. **Read data:** use `SELECT column_list FROM table` and add `WHERE` to filter. Use `ORDER BY` to sort and `LIMIT` to restrict output while exploring.
3. **Combine conditions.** Apply `AND` and `OR` with parentheses to make precedence explicit. Check whether each condition narrows or broadens the result.
4. **Aggregate.** Use functions such as `COUNT`, `SUM`, or `AVG` with `GROUP BY` to summarize records. Use `HAVING` for conditions on grouped results.
5. **Understand joins.** Relate tables using key columns and identify whether a join preserves unmatched rows. Avoid selecting ambiguous columns without table qualifiers.
6. **Modify data carefully.** Review `INSERT`, `UPDATE`, and `DELETE` concepts. In a real environment, use transactions and restrictive WHERE clauses; an UPDATE/DELETE without a proper condition can affect every row.
7. **Use parameterized queries in applications.** Never concatenate untrusted user input into SQL text.

## Verification
Predict the expected rows before executing a query, inspect the result, and explain each clause. SQL syntax varies slightly by database engine, so use the room's dialect.

## Query construction details
Write each query in stages: select columns, choose a table, add one WHERE condition, then add sorting or grouping. Use parentheses when combining AND/OR. For an UPDATE or DELETE, preview the matching rows with a SELECT using the same WHERE clause first; missing conditions can alter every row. In application code, bind user values as parameters rather than concatenating strings. Record expected row count and actual result so the query's effect is clear.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
