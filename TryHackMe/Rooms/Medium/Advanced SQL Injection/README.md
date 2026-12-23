# Advanced SQL Injection

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which parts of the SQL statement are controlled by application code?**

## Evidence review

1. Mark the report’s value positions, identifiers and sort direction separately. A customer ID represents data. A column name determines query structure.
2. Review the final driver call. Verify the customer ID is supplied separately and trace each supported sort label to a fixed application-selected expression. Check the default path as carefully as the normal one.

## Why parameter binding covers only part of a query

> **Illustrative evidence** · A report binds the customer ID but builds the sort column from a request field.

1. Mark every dynamic part of the report query. Separate the customer value from column names and sort direction because they have different grammatical roles.
2. Check that the customer ID uses a bound parameter. Trace each allowed sort label to a constant column expression chosen by the application.
3. Read the tests for an approved label, an unknown label and a missing direction. Confirm the fallback is fixed and documented.

**Interpretation** — A bound customer value protects one position. The sort expression still needs its own controlled mapping to prevent unexpected query structure.

## Assessment

> **Potential impact** · A report can bind customer data correctly yet allow unintended changes to its sort structure.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Bind values through the database driver and map supported identifiers and directions to fixed expressions. |

## Retest

Compare every permitted sort option with an unknown label and missing direction. Confirm the SQL structure stays within the defined set.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Overview

This room builds on SQL injection fundamentals with second-order injection, filter evasion, out-of-band techniques, automation, and mitigation. Its examples use a lab database and deliberately vulnerable applications. Keep all payload testing in the assigned environment.

## Tools and prerequisites

- Browser and Burp Suite Repeater for controlled requests.
- sqlmap only for the task that introduces automation.
- An interaction listener such as Burp Collaborator only if the room’s OOB task instructs you to use one.
- TryHackMe recommends prior SQL injection, SQLMap, OWASP Top 10, and Nmap knowledge.

## Task-by-task workflow

1. **Introduction and quick recap:** identify the difference between in-band, inferential/blind, and out-of-band SQLi. Note whether the application returns data directly, reveals a true/false difference, or requires an external interaction.
2. **Second-order SQL injection:** the room’s example is a book-review app at `/second/add.php`, with fields including SSN, book name, and author. Trace the value from storage to the later query: the first request may succeed normally, while a later feature triggers the unsafe query.
3. **Filter evasion:** use the lab’s stated filter and test one transformation at a time. Observe whether the filter is case-sensitive or whether comments/encoding change what reaches the database. Treat any bypass as specific to the demonstrated filter, not a general defense failure.
4. **Cookie injection:** inspect the task’s cookie-controlled input, preserve the baseline, then alter only the named cookie value and compare the application response.
5. **Blind/inferential techniques:** where a task uses a boolean or time difference, compare a true condition with a false control. Repeat measurements to rule out ordinary network delay.
6. **Out-of-band SQLi:** follow the room’s listener/domain setup and wait for the expected DNS or HTTP interaction. Confirm the callback evidence before drawing a conclusion.
7. **Automation and conclusion:** scope sqlmap to the exact room request and parameter; review the request and detection output. Finish by documenting parameterized queries as the core prevention, plus least-privileged DB accounts and controlled egress.

## Evidence to record

Save the request, parameter, test condition, response or callback evidence, and database context. For second-order cases, record both where the input was stored and where it was later used.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
