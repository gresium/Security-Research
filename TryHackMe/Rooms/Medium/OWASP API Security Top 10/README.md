# OWASP API Security Top 10

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

API endpoint discovery and common API authorization/configuration risks. Introduces major API security risks and how they affect application data and access. It focuses on common API weaknesses and practical ways to assess and mitigate them.


## Tools and how to use them

browser, Burp Suite, curl/Postman, room API and test accounts.

## Room workflow

1. Map the API routes, methods, parameters, authentication, and object identifiers used by the room app. Capture baseline requests.\n2. Test authorization using the provided roles/accounts: compare access to the same endpoint and object under each identity.\n3. Check the task's API risk categories (especially broken object-level authorization, broken authentication, property-level authorization, resource limits, and security misconfiguration) against observed behavior.\n4. Modify one request field at a time in Repeater and verify impact from the response; do not infer a flaw from a different status code alone.\n5. Record the endpoint, role, object, request, response, and specific OWASP API risk.\n6. Recommend object-level authorization, schema/property allowlists, rate limits, secure authentication, and inventory/version controls.

## Notes to keep

Record each task, the exact command/action, result, and evidence. Keep investigations and testing within the TryHackMe environment.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22OWASP%20API%20Security%20Top%2010%22)
