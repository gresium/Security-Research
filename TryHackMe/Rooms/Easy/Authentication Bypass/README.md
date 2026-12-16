# Authentication Bypass

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

testing login and authorization logic in a web app lab. Introduces weaknesses in login and authentication flows. It demonstrates how implementation mistakes can allow access without valid credentials and what defenders should check.


## Tools and how to use them

browser, Burp Suite Proxy and Repeater.

## Room workflow

1. Create a baseline by opening the login flow and capturing the request in Burp. Identify username, password, cookies, and redirect behavior.\n2. Compare valid and invalid login responses for status, length, error text, and session-cookie changes.\n3. Follow the room's specific bypass case (for example, logic/parameter handling or an exposed authenticated route); alter one request element at a time in Repeater.\n4. Confirm access by checking the page or data the task names, not merely a successful HTTP status.\n5. Record the request difference that caused the bypass.\n6. Defensive lesson: server-side authorization on every route, generic login errors, secure session handling, and rate limiting.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Authentication%20Bypass%22)
