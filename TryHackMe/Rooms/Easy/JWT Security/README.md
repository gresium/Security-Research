# JWT Security

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

JWT structure, claims, signatures, and validation errors. Introduces JSON Web Tokens and the role of signing and claims in web authentication. It explores common implementation mistakes and how to assess token handling.


## Tools and how to use them

browser, Burp Suite, jwt.io only for non-sensitive lab tokens.

## Room workflow

1. Capture the room's authenticated request and locate the JWT, if one is used.\n2. Decode the three segments (header, payload, signature) and note that Base64URL decoding does not verify the signature.\n3. Inspect claims such as issuer, audience, subject, and expiry; compare with the task's expected values.\n4. Follow the room's specific validation flaw exercise using only its test token and target; change one claim/header at a time in Repeater.\n5. Verify whether the server accepts the altered token and what access changes; do not treat a decoded token as trusted.\n6. Record the vulnerability and fixes: strict algorithm allowlist, signature verification, claim validation, short expiry, and secure key management.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22JWT%20Security%22)
