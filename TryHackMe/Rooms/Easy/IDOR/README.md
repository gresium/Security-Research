# IDOR

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

broken object-level authorization in a web application. Explains insecure direct object references and broken object-level authorization. It practices testing whether changing an identifier exposes another user's data or actions.


## Tools and how to use them

browser, developer tools, Burp Suite Repeater.

## Room workflow

1. Log into the room using the provided account and open the object/page the task specifies.\n2. Capture the request and identify the object identifier (ID, filename, UUID, or account parameter).\n3. Change only that identifier to another value explicitly supplied or predictable in the lab, then compare the response.\n4. Check whether another user's data or action is returned; a different ID alone is not a finding unless access control fails.\n5. Repeat with the second role/account if the room provides one and record the authorization boundary.\n6. Explain the fix: authorize the current user against the requested object on every server-side operation.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22IDOR%22)
