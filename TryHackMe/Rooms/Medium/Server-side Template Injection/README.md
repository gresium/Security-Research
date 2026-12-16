# Server-side Template Injection

**Difficulty:** Medium  
**Platform:** TryHackMe

## Room overview

Explores template injection caused by rendering untrusted input as a server-side template. It covers detection, impact, and why templates must separate data from executable expressions.

## Tools and how they are used

Browser and Burp Suite to submit controlled template expressions to the lab application; use the engine-specific syntax taught by the room.

## Suggested room workflow

Identify a rendering point, test harmless expressions, fingerprint the template engine from output, then follow only the lab's escalation tasks and note sandbox mitigations.

## What to capture in the walkthrough

- Room objective and lab scope.
- Tools, commands, requests, filters, or configuration changes used.
- Evidence that supports each answer or finding.
- What the finding means and the relevant defensive lesson.
- Your own screenshots, notes, and flags from the completed lab (if you choose to include them).

## Research reference

[Search Google for the official TryHackMe room page and task details](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Server-side%20Template%20Injection%22)

## Personal walkthrough

*Add your exact steps and findings after we work through the room.*
