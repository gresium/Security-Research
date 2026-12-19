# XXE Injection

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why did an XML import produce a network lookup?**

## Evidence review

1. Draw the import stages in order, including parsing, schema validation and business processing. Identify which stage was active when the lookup occurred.
2. Match the worker identity and job ID to DNS and egress records. A lookup attempt alone does not establish successful retrieval. Some applications obtain schemas from a separately configured resolver.

## Unexpected network activity during XML processing

> **Illustrative evidence** · An import job triggers an outbound lookup while parsing an XML document.

1. Note the import job ID and mark parsing and schema validation as separate stages. Both can occur before business processing begins.
2. Compare the DNS or proxy event time with those stage boundaries. Match the process identity because another job may share the same worker host.
3. Review effective parser settings and how approved schemas are loaded locally. Confirm routine imports complete with unnecessary outbound access disabled.

**Interpretation** — A lookup during validation may be a schema dependency. Distinguish attempted resolution from completed retrieval in the incident report.

## Assessment

> **Potential impact** · Unexpected external resolution can expose internal information or make imports dependent on an untrusted service.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Disable unnecessary external resource handling and provide approved schemas through a local resolver with restricted egress. |

## Retest

Process ordinary and externally dependent XML fixtures offline. Valid local imports should complete and unapproved resolution should stop without network activity.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Overview

This room progresses from XML structure and parser behavior to in-band XXE, out-of-band XXE, XXE-enabled SSRF, and mitigation. An XXE flaw occurs when an XML parser processes external entity references in attacker-controlled XML.

## Tools and lab setup

- TryHackMe AttackBox or a VPN-connected VM.
- Browser and Burp Suite Repeater (or OWASP ZAP) to inspect the XML request.
- The room’s deployable target. TryHackMe says to wait about three minutes after starting it, then visit the application URL shown in the room.

## Task-by-task workflow

1. **Introduction:** start the lab and note the target IP. Confirm the application is reachable before testing.
2. **Exploring XML:** inspect the request’s XML declaration, root element, tags, attributes, and entity references. Preserve a baseline request.
3. **XML parsing mechanisms:** determine whether the application parses XML and what parser behavior the task demonstrates. Compare a normal request with the lab’s controlled entity test.
4. **In-band XXE:** in Repeater, make only the XML changes specified by the task. Observe whether the response contains the requested local resource or parser output. Record the exact request and response.
5. **Out-of-band XXE:** follow the room’s callback setup and use the provided listener/interaction evidence. A lack of visible response does not mean no external request occurred; check the callback channel the exercise specifies.
6. **SSRF + XXE:** use the lab’s designated internal resource and distinguish parser-driven server requests from requests made by your own browser.
7. **Mitigation:** disable external entity and DTD processing when not required, use a hardened XML parser, validate expected document structure, and restrict outbound network access.
8. **Conclusion:** summarize the parser condition, observed impact, and control that prevents it.

## Safety and scope

XXE can read files or make server-side requests. Run the room’s proof only against the assigned lab and the exact resource requested by the task. Do not point payloads at real internal services.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
