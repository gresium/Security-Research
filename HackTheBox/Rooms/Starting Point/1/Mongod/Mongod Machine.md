# Mongod — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Starting Point — numbered folder 2 (Very Easy)
- **Focus:** Linux / MongoDB
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The notes record SSH on TCP/22 and MongoDB 3.6.8 on TCP/27017. They report unauthenticated database access and a custom database/collection containing a lab artifact.

## Concepts to understand

MongoDB stores BSON documents in databases and collections. Authentication, authorization roles, bind address, and network filtering must work together. TLS alone does not prevent an unauthorized client from querying data.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Confirm the database service and whether a read-only unauthenticated connection is possible. Enumerate only enough metadata to establish impact; avoid changing or bulk-exporting records.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Require authentication and least-privilege roles, bind only to trusted interfaces, enforce firewall segmentation, enable audit logging, and maintain supported software versions.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

Source output contains redacted/placeholder flag data and sample outputs. Database and collection names are included only where explicitly present in the supplied note; the raw scan was not supplied.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
