# XXE Injection

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

XML external entity injection occurs when an unsafe XML parser resolves attacker-controlled external entities. The room demonstrates how XML features can expose files or make server-side requests, and how parser configuration prevents it.

## Tools

- **Browser and Burp Suite Repeater:** inspect and edit the XML body sent to the lab endpoint.
- **curl:** send a reproduced lab request if the task calls for it.
- **TryHackMe target:** use only the supplied application and task paths.

## Step-by-step workflow

1. Start the target and locate the feature that accepts XML, such as a form, API request, or document upload.
2. Intercept the request. Confirm the content type and inspect the XML structure and fields expected by the application.
3. Replay the ordinary request in Repeater to establish a baseline response.
4. In the lab exercise, add the entity declaration and reference exactly as the task instructs. Begin with a harmless local test and observe whether the parser expands it.
5. For file disclosure or SSRF tasks, use only the specific file or internal endpoint named in the room. Compare the response and preserve the evidence that the entity was resolved.
6. Identify whether the parser's behavior exposes local data, causes an outbound request, or returns data out-of-band; answer each question from the demonstrated result.
7. Defensive lesson: disable DTD/external entity processing, use a hardened parser, validate expected XML structure, and restrict server egress.

## Reference

[TryHackMe: XXE Injection](https://tryhackme.com/room/xxeinjection)