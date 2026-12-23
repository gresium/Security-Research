# Preignition — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Starting Point — numbered folder 1 (Very Easy)
- **Focus:** Linux / HTTP and authentication
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The two submitted notes report nginx on TCP/80, discovery of an administrative endpoint, and successful login using a weak/default credential.

## Concepts to understand

Content discovery helps map an application’s reachable surface. A hidden URL is not an access control. Password policy, throttling, MFA, and authorization determine whether an exposed login is defensible.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Map visible application routes and record response behavior. For authentication checks, use the platform-provided scope and stop after proving the weakness; do not retain or publish usable passwords.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Remove unused admin routes, require unique credentials, protect administrative functions with MFA and network policy, rate-limit attempts, and log authentication events.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

Two Preignition files make overlapping claims. Neither source proves broad post-login privileges or describes all claimed application capabilities. Credential and flag strings were omitted.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
