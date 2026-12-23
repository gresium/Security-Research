# SpookyPass — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Challenges / Easy (Very Easy)
- **Focus:** Offline reverse engineering / binary logic
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The note describes an offline executable that prompts for a password and contains a password-checking path. It proposes static analysis with strings/decompiler tools and dynamic observation.

## Concepts to understand

Static analysis inspects program structure without execution; dynamic analysis observes behavior while running. A client-side embedded secret is recoverable because the executable and its comparison logic are available to the user. Obfuscation raises effort but is not a secure secret store.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Identify the binary format and architecture, inspect strings and control flow, map input handling to the success/failure branch, then validate the hypothesis in a local sandbox. Avoid publishing recovered secret values.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Do not embed authentication secrets or trusted authorization decisions in client binaries. Validate access on a server, use cryptographic designs appropriate to the problem, and treat obfuscation only as friction.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The source contains contradictory hypothetical password examples and a claimed final flag. Those values were removed; the exact binary is not among the supplied files, so analysis cannot be reproduced.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
