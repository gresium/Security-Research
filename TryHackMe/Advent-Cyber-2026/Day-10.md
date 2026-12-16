# Day 10 — Let Myself In

**Room:** SQL injection  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I tested a login form for SQL injection and compared the vulnerable query with the safer parameterized version.

## What happened

The portal showed a live query preview, so I could see where the form input was inserted into the SQL statement. The lab demonstrated how an input such as:

```text
' OR 1=1 --
```

can change the logic of a vulnerable login query. The quote closes the original string, `OR 1=1` adds a condition that is always true, and `--` comments out the rest of the line, including a password check.

This works only when an application builds SQL by concatenating untrusted input into the query. A **parameterized query** keeps the query structure separate from the supplied values, so input is treated as data instead of executable SQL.

## What I took away

A login page is not safe just because it asks for a password. The server must build database queries safely. Parameterized queries are the central prevention technique; filtering a few suspicious characters is not a reliable substitute.

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
