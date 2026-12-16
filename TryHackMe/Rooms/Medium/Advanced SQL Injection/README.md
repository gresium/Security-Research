# Advanced SQL Injection

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

Advanced SQL injection concepts in a controlled web lab, including reasoning about query context, database behavior, and second-order injection. The goal is to understand why unsafe query construction fails and how to verify a finding methodically.

## Tools

- **Browser and Burp Suite Repeater:** inspect and replay the application's requests.
- **sqlmap:** only for the room's tasks that explicitly introduce automated testing; manual reasoning comes first.
- **TryHackMe target and supplied account/data:** the authorized scope.

## Step-by-step workflow

1. Start the target and map the relevant pages, forms, and parameters. Record a normal request and response.
2. Test a candidate input in Repeater with a harmless quote or delimiter. Look for a changed response, database error, or timing difference; one error alone is not proof.
3. Determine the input context from the task (string, numeric, or another query position). Use the room's examples to reason about how the query is assembled.
4. Follow the task's union, blind, or database-specific exercise one question at a time. Change one parameter at a time and preserve the request/response evidence.
5. For second-order injection, trace where data is first stored and where it is later used. The dangerous query may occur on a different page from the original input.
6. If instructed to use sqlmap, target only the assigned URL/request and begin with the specified parameter; avoid broad options that modify data.
7. Record the vulnerable input, observed behavior, database context, and the secure fix: parameterized queries, least-privileged DB accounts, and safe error handling.

## Reference

[TryHackMe: Advanced SQL Injection](https://tryhackme.com/room/advancedsqlinjection)