# Day 10 — Let Myself In

**Room:** SQL injection  
**Status:** Completed

---

## Objective

I tested the room's login form and used its query preview to understand how unsafe SQL construction can change the meaning of a database query.

## 1. Inspect the login and query preview

The portal displayed a live preview of the SQL query built from the form input. I used that to see where the submitted username or password was being inserted. The important issue was that user-controlled text was being joined into the SQL statement as part of the query itself.

## 2. Test the vulnerable logic

The room demonstrated this input:

```text
' OR 1=1 --
```

The characters change the query in stages:

- The first quote closes the string the application had started.
- `OR 1=1` adds a condition that is always true.
- `--` starts an SQL comment, which can make the rest of the line—including the remaining password check—be ignored.

The exact effect depends on how the application builds its query. In the lab's vulnerable example, the altered condition changed the login decision.

## 3. Compare with the safe approach

With a parameterized query, the SQL structure is defined separately from the submitted values. The database treats the input as data rather than letting it become extra SQL syntax. Escaping or blocking a few characters is not a reliable replacement for parameterization.

## What I learned

SQL injection occurs when untrusted input is allowed to alter a query's structure. The fix is to use parameterized queries and apply authorization checks on the server, not to rely on a client-side form or a short blacklist.

---

<div align="center">

**Author / Gresa Hisa**

</div>
