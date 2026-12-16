# XXE Injection

**Difficulty:** Medium  
**Platform:** TryHackMe  
**Official room:** [XXE Injection](https://tryhackme.com/room/xxeinjection)

## Overview

This room progresses from XML structure and parser behavior to in-band XXE, out-of-band XXE, XXE-enabled SSRF, and mitigation. An XXE flaw occurs when an XML parser processes external entity references in attacker-controlled XML.

## Tools and lab setup

- TryHackMe AttackBox or a VPN-connected VM.
- Browser and Burp Suite Repeater (or OWASP ZAP) to inspect the XML request.
- The room’s deployable target. TryHackMe says to wait about three minutes after starting it, then visit `http://MACHINE_IP`.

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

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/xxeinjection)
- [PortSwigger Web Security Academy: XXE](https://portswigger.net/web-security/xxe)
- [PortSwigger: Testing for XXE with Burp Suite](https://portswigger.net/burp/documentation/desktop/testing-workflow/vulnerabilities/input-validation/xxe-injection/testing)
