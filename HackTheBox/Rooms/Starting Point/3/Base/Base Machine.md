# Base — Hack The Box Starting Point

## Lab details

- **Difficulty group:** Starting Point / Tier 2
- **Focus:** Linux / web application and file-upload handling
- **Status:** The existing repository notes report the observations summarized below; they were not independently reproduced during this cleanup.

## What the source records

The source describes web application weaknesses including file exposure, authentication logic, upload handling, and a later privilege review. The stages are distinct and the source’s claimed account data is intentionally omitted.

## Concepts and terminology

Temporary-file exposure, authentication, upload storage/execution, sudo configuration.

- **Enumeration:** collecting enough service and application evidence to understand the exposed surface.
- **Authorization:** the server-side decision about which identity may access a resource or operation.
- **Privilege boundary:** a change in effective permissions that must be explained with evidence rather than assumed.

## Evidence-led analysis

For each stage, note the observable input, the response or access decision, the identity involved, and the security impact. A service banner or open port is not proof of a vulnerability. Separate confirmed observations from explanations inferred from the source narrative. Keep target addresses, credentials, hashes, flags, and private data out of public notes.

## Defensive implications

Temporary-file exposure, authentication, upload storage/execution, sudo configuration. should be protected through least privilege, narrow network exposure, supported software, strong authentication, safe defaults, and centralized monitoring. Review access logs and configuration changes for evidence of misuse.

## Learning outcomes

- Explain the primary protocol or application feature in this room.
- Identify which access-control boundary failed, if the source evidence supports that conclusion.
- Describe the confidentiality, integrity, or availability impact.
- Recommend a preventive control and one useful detection signal.

## Gaps

The existing writeup is narrative-only; raw scan captures, screenshots, and session evidence were not supplied for this review. No flag, credential, payload, or unverified completion result is reproduced here.

## Personal notes

_Add your own sanitized observations here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
