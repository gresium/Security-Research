# Blue — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Easy machines (Easy)
- **Focus:** Windows / SMBv1 / MS17-010
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The note records Windows 7 SMB services and asserts that the host was vulnerable to MS17-010 and that SYSTEM access was obtained.

## Concepts to understand

MS17-010 is a Microsoft security bulletin covering SMBv1 vulnerabilities, including the flaw widely known as EternalBlue. Unsupported systems and unpatched SMB services create a high-impact remote risk. SMB exposure alone does not prove vulnerability; patch state and configuration matter.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Correlate operating-system and SMB observations with authoritative patch/configuration evidence. In a lab report, separate scanner indications from a validated impact result and avoid including weaponized exploit configuration.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Apply supported security updates, disable SMBv1 where compatible, segment SMB, restrict TCP/445, monitor anomalous SMB behavior, and retire unsupported Windows versions.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The source contains a runnable exploitation walkthrough and private-address sample output. Those steps were removed. The SYSTEM result is not independently verifiable from supplied artifacts.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
