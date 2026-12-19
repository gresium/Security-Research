# Active — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Easy machines (Easy)
- **Focus:** Windows / Active Directory
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The Active notes report an anonymously readable replication share, Group Policy Preferences data containing a recoverable service-account credential, a service principal name, a Kerberos service ticket hash, and eventual SYSTEM-level access.

## Concepts to understand

Legacy Group Policy Preferences could store an encrypted cpassword value whose historical encryption key was publicly known. Kerberoasting targets service tickets for accounts with SPNs; weak service-account passwords can be guessed offline. Credential exposure, ticket cracking, and privilege escalation are separate stages.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Trace the evidence chain at a high level: share permissions → policy artifact → account identity → SPN exposure → ticket material → privilege boundary. Keep actual passwords, hashes, host IPs, and cracking wordlists out of public notes.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Remove legacy stored credentials, rotate exposed passwords, use managed service accounts and long random secrets, minimize SPNs and privileges, audit directory replication/share access, and investigate possible credential use after exposure.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The DOCX/MD sources duplicate each other and contain live credentials, a hash format, a target address, and detailed cracking commands. All secrets and operational steps were removed; SYSTEM access is only what the notes claim.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author / Gresa Hisa**

</div>
