# Tabby — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Easy machines (Easy)
- **Focus:** Linux / PHP web app / Tomcat / LXD
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

Both Tabby files are byte-identical. They describe a PHP file-inclusion issue exposing Tomcat configuration, an application-management foothold, a backup archive, SSH access as a standard user, and an LXD-group privilege escalation.

## Concepts to understand

Local file inclusion/path traversal can disclose files outside an application’s intended directory. Tomcat deployment permissions are sensitive. LXD membership may grant powerful host access depending on configuration; container boundaries are not a substitute for least privilege.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Treat each stage independently: verify the file-read boundary, credential exposure, application role, user transition, group membership, and host/container boundary. Avoid retaining secrets, keys, password hashes, or persistence instructions.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Use allowlisted file identifiers rather than paths, store secrets outside web-readable locations, rotate exposed credentials, restrict Tomcat Manager, remove unnecessary LXD membership, and review privileged container configuration.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The duplicate source contains credentials, network addresses, flags, shell deployment commands, and persistence examples. Those were removed. Some observed values are inconsistent or placeholders; no independent verification was available.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author / Gresa Hisa**

</div>
