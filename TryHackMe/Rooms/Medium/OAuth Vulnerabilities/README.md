# OAuth Vulnerabilities

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

OAuth authorization flow and common implementation flaws. Explains OAuth flows, grant types, and common implementation mistakes. It demonstrates how weaknesses can expose tokens or enable account compromise, and how secure flow validation helps prevent them.


## Tools and how to use them

browser, Burp Suite, room's OAuth application and test accounts.

## Room workflow

1. Map the authorization flow: client, authorization server, resource owner, redirect URI, state, and token endpoint.\n2. Capture the room's authorization request and note `client_id`, `redirect_uri`, `response_type`, `scope`, and `state`.\n3. Follow the room's specific vulnerability task by changing only the relevant parameter/redirect or account context in Burp.\n4. Check whether state/PKCE, redirect URI matching, token audience, and account binding behave as expected.\n5. Verify impact using the lab account and record request/response evidence; never use real tokens.\n6. Explain the corresponding secure control: exact redirect allowlists, state/PKCE validation, secure token storage, and proper audience/scope checks.

## Notes to keep

Record each task, exact command/request, result, and evidence. Use only the room's assigned environment and stop after collecting the requested proof.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22OAuth%20Vulnerabilities%22)
