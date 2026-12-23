# Responder — Hack The Box Starting Point

## Lab details

- **Difficulty group:** Starting Point / Tier 1
- **Focus:** Windows web hosting, NTLM authentication, and credential exposure
- **Status:** The existing repository notes report an access chain through a web application and Windows authentication. Raw request captures and event evidence were not supplied for this review.

## What the source records

The repository writeup describes a web application routed through a virtual host, a file-inclusion issue in a page-selection parameter, and a Windows authentication flow that exposed a NetNTLMv2 challenge-response. It reports that the captured material was recovered to an account credential and then used for remote Windows administration. The separately uploaded file named `Responder Maschine.md` describes Bike instead; this rewrite uses the room-specific GitHub notes and does not reuse the mislabeled attachment.

## Concepts and terminology

- **Virtual host:** The web server selects a site based on the requested host name. An IP-only request may show a different default site.
- **File inclusion:** Application input influences which local or remote resource is loaded. Unsafe path selection can disclose files or trigger unintended network authentication.
- **NTLM challenge-response:** Authentication proof derived from a challenge and a secret; the exchange is not the same thing as sending the plaintext password.
- **NetNTLMv2 capture:** A captured response can be exposed to offline password guessing if the underlying password is weak.
- **WinRM:** Windows Remote Management is an administrative service whose access should be tightly restricted.

## Evidence-led analysis

A sound report separates the web flaw, the outbound authentication event, the captured response, account identification, and remote authorization. Each link needs evidence: request/response behavior, relevant authentication telemetry, and the identity and privilege context. A vulnerable parameter does not by itself prove remote code execution or administrator access.

The original repository notes included a reusable password and a full administrative-access claim. Those secrets are omitted here. The result remains source-reported because no sanitized capture, system log, or session transcript was supplied.

## Defensive implications

Constrain file selection to fixed allowlisted resources and canonical paths. Prevent the web server from initiating unnecessary outbound authentication, disable or restrict legacy name-resolution protocols where feasible, enforce strong unique passwords and MFA, and limit WinRM to management networks. Monitor outbound NTLM authentication, repeated authentication failures, and unusual WinRM logons.

## Learning outcomes

- Explain why a file-inclusion flaw can create an authentication side channel.
- Distinguish a captured challenge-response from a plaintext password.
- Trace authorization separately from credential exposure.
- Recommend controls for web input, outbound authentication, and remote administration.

## Gaps

The source does not include the original HTTP exchange, captured response, or event logs. Do not treat the reported administrative result as independently verified until those observations are available.

## Personal notes

_Add sanitized observations here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
