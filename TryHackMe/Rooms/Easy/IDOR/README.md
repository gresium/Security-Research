# IDOR

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [IDOR](https://tryhackme.com/room/idor)

## What you learn

The room explains insecure direct object references as a broken access-control flaw. It works through plaintext, encoded, hashed, and unpredictable object identifiers, where to look for them, and a final practical example accessing another user's data.

## Tools

- TryHackMe web application and provided account
- Browser and developer tools
- Burp Suite Proxy and Repeater
- Encoding/decoding utilities where the task calls for them

## Room workflow

1. In the introductory example, identify the object reference in the URL, request body, or API call. Confirm what record the application returns for your own account.
2. In the encoded-ID task, determine the encoding from the observed value, decode it, and test the corresponding object reference only in the room.
3. In the hashed-ID task, compare known identifiers and use the supplied examples to understand whether the hash is predictable or reversible; do not assume a hash is encryption.
4. In the unpredictable-ID task, inspect other places the application may disclose a reference, such as links, responses, or related records. A hard-to-guess ID still requires authorization checks.
5. In the final practical task, capture the request in Burp and vary the object identifier within the lab. Verify whether the server returns data that belongs to another user.
6. Record the affected object, changed parameter, and evidence of unauthorized access. The security fix is an ownership/permission check on every object operation, regardless of identifier format.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/idor)
- [OWASP API Security: Broken Object Level Authorization](https://owasp.org/API-Security/editions/2023/en/0xa1-broken-object-level-authorization/)