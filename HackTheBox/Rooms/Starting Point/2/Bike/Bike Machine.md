# Bike — Hack The Box

## Lab details

- **Platform:** Hack The Box
- **Difficulty grouping:** Starting Point — numbered folder 2 (Very Easy / Starting Point (source label))
- **Focus:** Linux / Node.js web application
- **Status:** The source notes report the observations below; they were not independently reproduced in this review.

## What the source records

The Bike note reports HTTP on TCP/80, SSH on TCP/22, an Express application, and identifies Handlebars as the server-side template engine. It claims that user-controlled template evaluation led to command execution.

## Concepts to understand

Server-side template injection (SSTI) occurs when untrusted input is interpreted as template syntax rather than inserted as inert data. Template engines may expose helpers or runtime objects; escaping output does not make dynamic template compilation safe.

## Evidence-led analysis notes

A useful writeup separates what was observed from what was inferred. Record the service or application behavior that supports each finding, the identity and permissions under which it occurred, and the impact that follows. Preserve only the minimum evidence needed to explain the result. Use placeholders for lab addresses and redact secrets before publishing.

The source files provide a narrative rather than a complete evidence package in several places. Where a scan transcript, screenshot, packet capture, application version, or session log is absent, this writeup does not invent one. The source-reported outcome should be checked against your own notes if you want to add more precise detail later.

## Safe learning workflow

Map the request and response flow, identify where input enters rendering, and distinguish ordinary reflected text from server-side evaluation using harmless, non-executing checks. Document the engine only when supported by response behavior or application evidence.

Keep activity within the HTB target and the scope of the active lab. This writeup intentionally omits credentials, flag values, weaponized payloads, persistence actions, and copy-paste exploitation commands. It focuses on the reasoning behind the finding and how defenders can prevent the same class of failure.

## Defensive implications

Keep templates fixed and pass untrusted values as data; use context-aware output encoding; avoid unsafe helper exposure; sandbox rendering where possible; isolate the app with least privilege and monitor unexpected child processes.

## Key learning outcomes

After reviewing this lab, you should be able to:

- Explain the service or application concept in plain language.
- State what evidence supports the reported weakness and what evidence is still missing.
- Describe how the weakness affects confidentiality, integrity, or availability.
- Recommend a control that prevents the condition and a monitoring signal that could detect it.
- Distinguish a confirmed result from a plausible but unverified step in an attack chain.

## Gaps and verification notes

The source contains runnable SSTI-to-command execution material and an asserted root outcome. That material is excluded. The exercise completion result is not independently evidenced.

## Personal notes

_Add your own observations, evidence references, and corrections here._

---

<div align="center">

**Author | Gresa Hisa**

</div>
