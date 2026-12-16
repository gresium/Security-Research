# Authentication Bypass

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Authentication Bypass](https://tryhackme.com/room/authenticationbypass)

## What you learn

The room demonstrates four common authentication weaknesses in a deliberately vulnerable website: username enumeration, brute-force login, a logic flaw, and cookie tampering. Each task shows how a different implementation mistake can expose a restricted area.

## Tools

- TryHackMe AttackBox and room web application
- Browser
- Burp Suite Proxy and Repeater
- The room-provided username/password lists where specified

## Room workflow

1. Start the lab machine and open the target URL shown in the room. Complete the brief before interacting with the login.
2. In **Username Enumeration**, submit valid-looking and invalid usernames. Compare the application's responses for differences that reveal whether an account exists.
3. In **Brute Force**, use the room's supplied lists and the prescribed tool/workflow against the lab login only. Confirm a candidate by successfully authenticating; a response difference alone is not proof.
4. In **Logic Flaw**, trace the login or account workflow and identify which user-controlled condition can be manipulated. Change one input at a time and verify the resulting access.
5. In **Cookie Tampering**, inspect the session or identity cookie in the browser/Burp, modify it as the task directs, and verify whether the server improperly trusts the changed value.
6. For every task, record the exact response or page that confirms the bypass. Do not reuse these techniques against real sites.

## Defensive takeaways

Use generic authentication errors, rate-limit attempts, protect session cookies, and enforce authorization on the server for every restricted action.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/authenticationbypass)
- [TryHackMe: Authentication module](https://tryhackme.com/module/authentication)