# SQLMap: The Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Did the database actually cause the recorded delay?**

## Evidence review

1. Match each existing report entry with application tracing by request reference. Compare queue wait, backend execution, database duration and total latency.
2. Inspect the corresponding database access code for separate binding of data values. Slow responses across unrelated handlers may come from shared infrastructure.

## Assessing an automated database finding

> **Illustrative evidence** · A saved report cites slow responses as evidence of a database issue.

1. Match slow responses in the saved report with request IDs from the application log. Keep the start time and duration for each layer.
2. Compare database time, queue time and total request time. A delay before the query begins has a different cause from a long-running query.
3. Review the corresponding database calls for typed parameter binding. Use code evidence to assess whether untrusted text can alter query structure.

**Interpretation** — If queue time accounts for the delay across unrelated routes, the timing observation alone does not establish a database flaw.

## Assessment

> **Potential impact** · Incorrectly attributing a queue delay to database query handling can leave the true performance problem unresolved.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Separate timing diagnostics from code review and use typed parameter binding for database values. |

## Retest

Compare test traces for a queue delay and a slow database operation. Confirm the monitoring view identifies the actual slow component.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

**Estimated time:** 45 minutes

## Overview

This room introduces SQL injection, explains how sqlmap automates testing, and provides a practical exercise. The purpose is to learn how to validate a suspected injection and interpret results in a deliberately vulnerable lab.

## Tools and environment

- **sqlmap** on the TryHackMe AttackBox.
- The room’s vulnerable application and assigned target.
- **Browser** or **Burp Suite** to identify the input parameter and capture the request.

SQL Fundamentals knowledge is useful but not required. Keep all testing within the room target.

## Task-by-task workflow

### 1. Introduction

Understand the application/database relationship: user input may be used to construct a SQL query. If untrusted input is inserted into a query unsafely, it can alter the query’s meaning.

### 2. SQL injection vulnerability

Use the room’s example to identify the input and observe how a normal value affects the page. Then compare a harmless test value or the exact test from the task. Look for a response difference that indicates the input is reaching a database query; do not infer vulnerability from an error message alone.

### 3. Automated SQL injection tool

First inspect sqlmap’s options:

```bash
sqlmap --help
```

Use the exact room URL, parameter, and value. For a GET parameter, the general form is:

```bash
sqlmap -u ' -p <PARAM> --batch
```

For a captured POST request, save the request to a file and use the room’s prescribed request-file option, commonly `-r request.txt`. Confirm the selected parameter and review the reported injection evidence and database fingerprint.

### 4. Practical exercise

Run only the tests needed to answer the task. If the room asks for database enumeration, sqlmap supports staged options such as:

```bash
sqlmap -u '<ROOM_URL>' -p <PARAM> --dbs
sqlmap -u '<ROOM_URL>' -p <PARAM> -D <DATABASE> --tables
sqlmap -u '<ROOM_URL>' -p <PARAM> -D <DATABASE> -T <TABLE> --columns
```

If the task specifically requests data, scope extraction to the named database, table, and columns. Do not jump directly to broad dumps or operating-system features.

### 5. Conclusion and remediation

Record the request, parameter, exact command, detection result, and output that supports the answer. The defensive fix is parameterized queries/prepared statements, least-privileged database accounts, and avoiding detailed database errors in user-facing responses.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
