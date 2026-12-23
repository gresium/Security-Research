# Fawn — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Starting Point — numbered folder 1 (Very Easy)
- **Focus:** Linux / FTP
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The note records FTP on TCP/21, a vsftpd banner, and successful anonymous access. It states that a directory listing and a flag file were available.

## Concepts to understand

FTP control and data connections are distinct; traditional FTP does not protect credentials or file contents with encryption. Anonymous access is a deliberate account mode whose permissions still require careful scoping.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Identify the service and version, inspect the authentication policy, and review the permissions and contents exposed to an anonymous principal. Record whether access is read-only or permits changes.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Disable anonymous access unless a documented public download use case requires it; restrict the exposed directory; use SFTP or properly configured FTPS; monitor anonymous sessions and unusual transfers.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The source reports anonymous login and a file retrieval but includes no retained packet capture or exact file listing. No flag text is reproduced.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
