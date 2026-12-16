# XXE Injection

**Difficulty:** Medium  
**Platform:** TryHackMe

## Room overview

Explains XML external entity injection and how unsafe XML parsing can disclose files or trigger server-side requests. It covers parser behavior and secure configuration.

## Tools and how they are used

Burp Suite or browser requests to the lab app and an XML parser target; inspect XML input and entity resolution behavior.

## Suggested room workflow

Locate XML input, test the room's controlled entity cases, observe whether local/external entities resolve, and document parser hardening and input-validation defenses.

## What to capture in the walkthrough

- Room objective and lab scope.
- Tools, commands, requests, filters, or configuration changes used.
- Evidence that supports each answer or finding.
- What the finding means and the relevant defensive lesson.
- Your own screenshots, notes, and flags from the completed lab (if you choose to include them).

## Research reference

[Search Google for the official TryHackMe room page and task details](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22XXE%20Injection%22)

## Personal walkthrough

*Add your exact steps and findings after we work through the room.*
