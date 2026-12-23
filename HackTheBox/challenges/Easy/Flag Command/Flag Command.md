# Flag Command — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Challenges / Easy (Easy)
- **Focus:** Web challenge / client-side game logic
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The note describes an interactive browser game in which an apparent failure state did not end the challenge; a previously discovered secret remained relevant and a later validation step reportedly returned success.

## Concepts to understand

Client-side applications can expose state and logic through browser resources and developer tools. UI messages can be misleading if validation is deferred or state persists across transitions. This is a logic-analysis lesson rather than proof of a server-side vulnerability.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Observe state transitions and network/browser evidence, preserve clues, and test the intended workflow carefully. Distinguish a game mechanic from a security vulnerability; do not assume a UI error means all state was discarded.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

For real applications, validate important state transitions server-side, avoid relying on hidden client-side values for authorization, and make error/success states consistent.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The source includes the flag text and describes a particular completion sequence. Flag text has been omitted; no extra mechanics are inferred beyond the source.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
