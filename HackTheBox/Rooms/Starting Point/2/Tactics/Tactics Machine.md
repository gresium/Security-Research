# Tactics — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Starting Point — numbered folder 2 (Starting Point)
- **Focus:** Windows / SMB
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The note describes SMB enumeration, administrative share access, and remote command execution. It uses placeholder target addresses and example output rather than a captured scan.

## Concepts to understand

SMB supports file/printer sharing and RPC. Administrative shares are normally restricted to authorized administrators; share access and remote service execution require separate permissions. A reachable port alone does not establish an exploitable condition.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Record the SMB dialect, signing policy, share names, authentication outcome, and effective permissions. Use only approved accounts and read-only checks unless the lab explicitly requires a controlled action.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Restrict SMB to trusted network segments, disable obsolete SMB versions, require strong authentication and signing according to policy, audit administrative shares, and limit local administrator reuse.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The file contains generic commands and placeholder credentials/flags. Its “successful” access and root claims cannot be verified from the source and are not repeated as facts.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
