# Advanced SQL Injection

**Difficulty:** Medium
**Platform:** TryHackMe
**Official room:** Advanced SQL Injection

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

## Why parameter binding covers only part of a query

**Practice scenario** · A report binds the customer ID but builds the sort column from a request field.

A column name is SQL structure. Ordinary value placeholders generally cannot stand in for identifiers.

**How to verify** · Map supported sort labels to fixed columns and directions. Verify unsupported labels are rejected or mapped to a documented default.

[Back to Medium rooms](../README.md)
