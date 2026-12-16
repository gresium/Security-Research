# CSRF Introduction

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

cross-site request forgery and request integrity protections. Explains cross-site request forgery and how a browser can be induced to send an unwanted authenticated request. It covers the role of anti-CSRF protections and secure request design.


## Tools and how to use them

browser, Burp Suite, room-provided HTML page.

## Room workflow

1. Sign in to the room's target site using the provided account and inspect the sensitive action request. Record method, cookies, body, and any CSRF token.\n2. Follow the task to create or use the supplied external HTML page that submits the same action; use only the room target and test account.\n3. Load the page in the lab browser while authenticated, then inspect whether the state change occurred.\n4. Compare the request with the legitimate one and identify whether the browser automatically attached cookies and whether a token/origin check was missing.\n5. Confirm the result in the target UI or response.\n6. Explain defenses: anti-CSRF tokens, SameSite cookies, origin checks, and re-authentication for high-impact actions.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22CSRF%20Introduction%22)
