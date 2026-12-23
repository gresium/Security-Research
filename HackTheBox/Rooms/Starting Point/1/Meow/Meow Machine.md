# Meow — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Starting Point — numbered folder 1 (Very Easy)
- **Focus:** Linux / Telnet
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The source scan records TCP/23 as Telnet and the notes report access to a privileged account without a password. The exact target address is intentionally masked.

## Concepts to understand

Telnet sends session content without transport encryption; authentication and authorization are separate controls. A root-level remote login magnifies the impact of an authentication failure.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Treat protocol identification as evidence, then assess whether authentication is required and which account context is granted. In a real assessment, document only the minimum proof needed; do not collect unrelated secrets or create persistence.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Retire Telnet in favor of a secure administration channel; block remote root login; prohibit empty passwords; use least privilege, network restrictions, and centralized authentication monitoring.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

Source claims blank-password privileged access and a flag location, but has no retained raw scan artifact and uses illustrative host data. The reported result is preserved as a source claim, not independently verified.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
