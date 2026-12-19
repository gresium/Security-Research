# Hammer

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Where does Hammer’s account recovery end and role enforcement begin?**

## Evidence review

1. Arrange the saved recovery events around the account identifier. Identify when recovery was approved, when a new login was established and when an application action first required a privileged role.
2. Compare the account’s stored role at issuance with the role recorded by the issuer and the action-level authorisation decision. A correct recovery process does not itself grant administrative authority.

## Separating recovery from privilege

> **Illustrative evidence** · A password reset completes and a new session receives a token with a role claim.

1. Place the reset completion, new login and first protected action in timestamp order. Use an anonymised account ID to join the records.
2. Compare the role stored at the time of issuance with the role recorded by the issuer. Current roles may have changed since the incident.
3. Check the permission required by the protected action and the decision recorded by the server. Recovery and authorisation should be independently enforced.

**Interpretation** — A correct reset followed by a wrong role points to an issuance or mapping problem. A correct role with an inappropriate allow decision points to enforcement.

## Assessment

> **Potential impact** · If recovery and privilege assignment share an unchecked state transition, an ordinary account may receive excessive permissions.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Keep identity recovery independent from role updates and enforce action permissions using authoritative server state. |

## Retest

Check that recovery preserves an ordinary user’s existing role, invalidates obsolete recovery state and produces an auditable decision for a restricted operation.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
