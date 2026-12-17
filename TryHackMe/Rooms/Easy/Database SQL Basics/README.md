# Database SQL Basics

## Room objective
This completed room introduces relational databases, tables, rows, columns, and the SQL statements used to retrieve and manage data. It builds the foundation for understanding how applications query databases and how insecure queries can be abused.

## Query workflow
1. **Map the schema.** Identify database, table, columns, data types, primary keys, and relationships from the room's example.
2. **Read data:** use `SELECT column_list FROM table` and add `WHERE` to filter. Use `ORDER BY` to sort and `LIMIT` to restrict output while exploring.
3. **Combine conditions.** Apply `AND` and `OR) with parentheses to make precedence explicit. Check whether each condition narrows or broadens the result.
4. **Aggregate.** Use functions such as `COUNT`, `SUM`, or `AVG` with `GROUP BY` to summarize records. Use `HAVING` for conditions on grouped results.
5. **Understand joins.** Relate tables using key columns and identify whether a join preserves unmatched rows. Avoid selecting ambiguous columns without table qualifiers.
6. **Modify data carefully.** Review `INSERT`, `UPDATE`, and `DELETE` concepts. In a real environment, use transactions and restrictive WHERE clauses; an UPDATE/DELETE without a proper condition can affect every row.
7. **Use parameterized queries in applications.** Never concatenate untrusted user input into SQL text.

## Verification
Predict the expected rows before executing a query, inspect the result, and explain each clause. SQL syntax varies slightly by database engine, so use the room's dialect.

## Query construction details
Write each query in stages: select columns, choose a table, add one WHERE condition, then add sorting or grouping. Use parentheses when combining AND/OR. For an UPDATE or DELETE, preview the matching rows with a SELECT using the same WHERE clause first; missing conditions can alter every row. In application code, bind user values as parameters rather than concatenating strings. Record expected row count and actual result so the query's effect is clear.

## Practical analysis workflow

Reproduce each task in a small script or console expression and inspect both the value and its type. Trace input through the relevant statements, noting where coercion, scope, control flow, or a function call changes the result. For debugging, reduce the example to the smallest failing case, add a print or debugger breakpoint, and rerun it.

When you write a fix, explain the underlying rule instead of only recording the final output. Test a normal input, a boundary value, and an invalid input. Keep secrets and environment-specific paths out of committed examples, and make sure snippets are clearly marked as illustrative when the room's exact answer depends on its provided files.
