# CSRF Introduction

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [CSRF Introduction](https://tryhackme.com/room/csrfintroduction)

## What you learn

This room shows how a malicious page can cause a logged-in user's browser to submit an unwanted state-changing request. The key issue is that browsers automatically attach session cookies, while the vulnerable application does not adequately verify that the request came from its own interface.

## Tools

- Room website and provided test account
- Browser with developer tools
- Burp Suite Proxy / Repeater
- The supplied external HTML page or lab editor

## Room workflow

1. Sign in to the target with the room-provided account. Find the sensitive state-changing action and capture its request in Burp.
2. Note the HTTP method, endpoint, cookie, content type, and form fields. Check whether the request includes an anti-CSRF token or other request-origin validation.
3. Use the room's supplied external HTML page to reproduce the request. Keep the destination and account limited to the TryHackMe lab.
4. While still authenticated in the lab browser, load that page and observe whether the target performs the action.
5. Confirm the state change in the target application, then compare the forged request with the legitimate one to explain why it succeeded.
6. Contrast this with the token-protected example: a request lacking a valid token should fail. Explain defenses including unpredictable CSRF tokens, SameSite cookies, and origin validation.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/csrfintroduction)
- [OWASP Cross-Site Request Forgery Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html)