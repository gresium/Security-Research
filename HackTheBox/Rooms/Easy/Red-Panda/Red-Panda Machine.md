# Red-Panda — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Easy machines (Easy)
- **Focus:** Linux / Spring Boot / Java / scheduled XML processing
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The note describes an input-rendering issue and a privilege-escalation chain involving application logs, path handling, image metadata, XML processing, and a privileged scheduled job. It claims the chain exposed a root SSH key.

## Concepts to understand

SSTI is unsafe evaluation of template syntax. Log poisoning occurs when attacker-controlled values enter logs later consumed as trusted input. Path traversal breaks intended directory boundaries. XXE arises when an XML parser resolves external entities. Chaining across trust boundaries can turn a low-privilege input into privileged file disclosure.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Keep the chain causal and evidence-based: identify the input source, log sink, scheduled consumer, parser configuration, and privilege context. In a report, show sanitized evidence for each link, and distinguish confirmed behavior from inferred links.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Use parameterized/fixed templates, sanitize and structure logs, reject traversal after canonicalization, disable external entity resolution, run scheduled jobs with least privilege, and protect private keys with strict permissions.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

Source contains runnable injection payloads, private-key extraction, SSH steps, and flag placeholders. Those are omitted. The elaborate chain is accepted as the source’s narrative, not independently validated.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
