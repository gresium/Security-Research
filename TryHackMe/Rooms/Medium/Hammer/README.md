# Hammer

**Difficulty:** Medium
**Platform:** TryHackMe
**Official room:** Hammer

## Overview

Hammer is a one-task web challenge about bypassing authentication and achieving code execution in a deliberately vulnerable target. Independent write-ups corroborate the attack chain: reconnaissance, exposed log information, password-reset OTP handling, then JWT key selection and authorization flaws. Treat those details as a cross-check; confirm every step against the live room because infrastructure and files can change.

## Tools

- Nmap for the room host’s exposed services.
- Browser and Burp Suite Repeater for HTTP requests, response comparisons, and headers.
- Gobuster or ffuf if the room’s reconnaissance requires content discovery.
- A JWT decoder and signing utility for inspecting the token behavior demonstrated by the room.
- The assigned TryHackMe target only.

## Investigation workflow

1. **Reconnaissance:** start the machine and scan only its assigned IP. Record open ports, service versions, and the web application’s port. Browse the site and inspect source, links, and error responses.
2. **Content discovery:** enumerate likely application paths at a controlled rate. Validate each result manually. The published walkthroughs report a developer-related note and an exposed log path; verify these in your instance before relying on them.
3. **Authentication and recovery:** inspect the login and password-reset flows in Burp. Compare normal and invalid responses. If the task’s reset flow uses a one-time code, observe how rate limiting is applied and whether the client can influence the identifier used for throttling.
4. **JWT analysis:** after authenticating, inspect the token header and claims. Determine which fields control key selection and authorization, then follow the room’s evidence to verify the weakness. Do not reuse tokens or keys outside this target.
5. **Impact verification:** use only the room’s command-execution feature and the proof requested by TryHackMe. Record the request, response, and final identity/flag evidence; stop once the lab objective is confirmed.
6. **Remediation:** rate-limit OTP attempts server-side by account and source, avoid trusting spoofable forwarding headers, protect logs and key files, select signing keys from a fixed server-side configuration, and enforce authorization on every command action.

## Evidence log

Keep a chronological record of ports, paths, request changes, response differences, token fields, and proof. A successful status code alone does not prove the bypass; confirm the authenticated role and the requested room objective.

## Separating recovery from privilege

**Practice scenario** · A password reset completes and a new session receives a token with a role claim.

Recovery establishes control of an account. Elevated permissions require an independent server-side decision tied to that account.

**How to verify** · Match the reset event, session issuance and privileged action logs. Identify the earliest point where the effective role differs from the stored role.

[Back to Medium rooms](../README.md)
