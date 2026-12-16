# IDOR - Santa's Little IDOR

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

broken object-level authorization in a seasonal web app. A seasonal hands-on room about insecure direct object references. It demonstrates how weak authorization checks can expose another user's data and how object-level access controls should be tested.


## Tools and how to use them

browser and Burp Suite Repeater; room's supplied accounts.

## Room workflow

1. Log in with the room account and open Santa's assigned package/order record. Capture the request in Burp.\n2. Identify the object identifier used by the API or URL (such as package ID or user ID).\n3. Change only the identifier to another value described by the task and replay it.\n4. Compare the response and verify whether the app returns another user's record without authorization.\n5. Follow the room's task sequence for the other object/action checks and record request/response evidence.\n6. Explain the fix: server-side per-object authorization, ownership checks, and non-reliance on hidden or random IDs.

## Notes to keep

Record the task, the exact command/request, the result, and the evidence that supports your answer. Use only the assigned room assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22IDOR%20-%20Santa's%20Little%20IDOR%22)
