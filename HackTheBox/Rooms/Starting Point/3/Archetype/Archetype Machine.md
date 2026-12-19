# Archetype — Hack The Box Starting Point

## Lab details

- **Difficulty group:** Starting Point / Tier 2
- **Focus:** Windows / SMB and Microsoft SQL Server
- **Status:** The existing repository notes report the observations summarized below; they were not independently reproduced during this cleanup.

## What the source records

The source describes a chain from an exposed SMB share to database access and a later privilege boundary. Treat share access, stored credentials, database execution rights, and OS privilege as separate findings.

## Concepts and terminology

SMB permissions, secret storage, SQL Server roles, service identities, least privilege.

- **Enumeration:** collecting enough service and application evidence to understand the exposed surface.
- **Authorization:** the server-side decision about which identity may access a resource or operation.
- **Privilege boundary:** a change in effective permissions that must be explained with evidence rather than assumed.

## Evidence-led analysis

For each stage, note the observable input, the response or access decision, the identity involved, and the security impact. A service banner or open port is not proof of a vulnerability. Separate confirmed observations from explanations inferred from the source narrative. Keep target addresses, credentials, hashes, flags, and private data out of public notes.

## Defensive implications

SMB permissions, secret storage, SQL Server roles, service identities, least privilege. should be protected through least privilege, narrow network exposure, supported software, strong authentication, safe defaults, and centralized monitoring. Review access logs and configuration changes for evidence of misuse.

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

**Author / Gresa Hisa**

</div>
