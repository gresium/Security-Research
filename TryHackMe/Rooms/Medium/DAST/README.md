# DAST

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

testing a running web application and triaging dynamic findings. Introduces dynamic application security testing against a running application. It explains what DAST can detect, how to interpret findings, and where it fits in a secure development process.


## Tools and how to use them

room application, browser, Burp Suite or specified DAST scanner.

## Room workflow

1. Confirm the room's target URL, test account, and permitted scope; use the lab app only.\n2. Browse the application to build a sitemap and authenticate if the task requires it.\n3. Configure the room's scanner/test tool for the target and crawl only in-scope routes; avoid destructive or high-volume checks.\n4. Review findings one by one, reproduce the request manually, and distinguish confirmed vulnerabilities from scanner false positives.\n5. Record endpoint, input, response evidence, impact, and severity rationale.\n6. Retest after the room's proposed fix and note DAST limitations such as code paths it cannot reach.

## Notes to keep

Record each task, the exact command/action, result, and evidence. Keep investigations and testing within the TryHackMe environment.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22DAST%22)
