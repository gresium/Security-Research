# Session Management

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

session creation, cookie/token handling, expiry, and invalidation. Explains how web applications create, maintain, and invalidate user sessions. It covers cookies, session identifiers, and common weaknesses in session handling.


## Tools and how to use them

browser developer tools, Burp Suite.

## Room workflow

1. Sign in to the room app and inspect the session cookie or token in browser storage and the HTTP request.\n2. Record flags such as Secure, HttpOnly, SameSite, path, domain, and expiry.\n3. Use Repeater to compare authenticated and unauthenticated requests; remove or alter the session value only in the lab.\n4. Test logout and expiry according to the task, then verify whether the old session still works.\n5. Follow the room's session-fixation or token exercise only if specified; note the before/after identifier.\n6. Explain mitigations: rotate session IDs after login/privilege change, secure cookie flags, short idle/absolute expiry, and server-side invalidation.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Session%20Management%22)
