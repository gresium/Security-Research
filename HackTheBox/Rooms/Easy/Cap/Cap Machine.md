# Cap — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Easy machines (Easy)
- **Focus:** Linux / web application / PCAP analysis / privilege boundary
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The note describes a web security-snapshot feature, an ID-based PCAP retrieval path, cleartext FTP credentials in a capture, credential reuse for SSH, and a later privilege-escalation claim.

## Concepts to understand

An IDOR (insecure direct object reference) occurs when an application uses an object identifier without checking whether the requester is authorized for that object. PCAP files may contain plaintext application data. Credential reuse can turn a data-disclosure flaw into account compromise.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Review authorization for each object request; compare access only within the authorized lab; inspect a provided capture for protocol-level evidence and redact secrets. Validate any later privilege claim separately rather than assuming the initial foothold implies escalation.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Enforce server-side object authorization, use unpredictable IDs only as defense in depth, minimize capture retention, encrypt protocols, redact secrets, rotate exposed credentials, and restrict sudo/capabilities.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The source has no recorded scan output and includes incomplete placeholders. It reports the chain but provides insufficient evidence for the root-escalation mechanism; that gap remains explicit.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author / Gresa Hisa**

</div>
