# Jerry — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Easy machines (Easy)
- **Focus:** Windows / Apache Tomcat
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The note records Tomcat on TCP/8080 and describes a manager interface with default credentials and application deployment leading to SYSTEM-level access.

## Concepts to understand

Tomcat Manager is an administrative interface. Deployment rights are effectively code-execution rights in the application’s security context. A web process running with excessive OS privileges turns application compromise into a host-level incident.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Document service/version evidence, whether management endpoints are exposed, and the access-control result. Do not publish working credentials, deployable archives, or shell payload instructions.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Remove default accounts, restrict Manager to a management network, grant the minimum required roles, keep Tomcat current, run it as a low-privilege service identity, and alert on application deployment events.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The source includes default credentials and weaponized deployment steps; removed. Its claim that the web service runs as SYSTEM depends on configuration and is not independently evidenced.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
