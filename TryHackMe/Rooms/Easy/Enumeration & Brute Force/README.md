# Enumeration & Brute Force

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

account enumeration and controlled password-guessing defenses. Covers account enumeration and password-guessing risks in web authentication. It focuses on recognizing weak login protections and the defensive controls that limit abuse.


## Tools and how to use them

browser, Burp Intruder or Hydra only as directed, supplied lab accounts.

## Room workflow

1. Capture the login request and compare responses for a known and unknown username using the room's test accounts.\n2. Note differences in error text, status, response length, timing, and reset behavior that could reveal account validity.\n3. If the lab requires a guessing exercise, use only the supplied wordlist and account/endpoint, with the rate or request limit specified by the task.\n4. Stop once the requested evidence is obtained; avoid broad or high-rate guessing.\n5. Explain defenses: generic responses, throttling, MFA, breached-password screening, and monitoring.\n6. Record exact evidence and task scope.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Enumeration%20%26%20Brute%20Force%22)
