# Inject — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Easy machines (Easy)
- **Focus:** Linux / Spring application / file handling
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The note claims a web application with upload functionality, a file-inclusion issue, a Spring Cloud Function CVE, user transitions, and a misconfigured automation-based privilege escalation.

## Concepts to understand

File upload handling, path resolution, and framework-level code execution are different risk classes. CVE-2022-22963 concerns Spring Cloud Function routing/expression handling in affected versions; an application’s actual version and reachable vulnerable path must be established before attributing the CVE.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Separate observations from hypotheses: confirm the deployed framework/version, trace file handling and authorization, and document each privilege boundary with evidence. Avoid using exploit strings or shell payloads in this educational writeup.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Patch affected Spring components, validate and store uploads outside executable paths, canonicalize and constrain file references, run services with minimal privileges, and review automation inputs and secrets.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The note uses placeholder IPs, mixes possible LFI and CVE explanations, and provides no retained proof of versions or the claimed user transitions. The complete chain is marked unverified.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author / Gresa Hisa**

</div>
