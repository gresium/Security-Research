# Secure Network Architecture

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

segmentation, trust boundaries, and placement of network security controls. Introduces how to design network architecture with security controls built into the layout. It covers segmentation, trust boundaries, and placement of protective systems to reduce the impact of compromise.


## Tools and how to use them

room topology diagrams and architecture scenarios.

## Room workflow

1. Identify assets, user groups, trust zones, external connections, and critical data flows in the diagram.\n2. Draw trust boundaries and note where traffic crosses between zones.\n3. Place controls from the task (firewalls, VPN gateways, IDS/IPS, proxies, jump hosts) to enforce the required flows and block unnecessary paths.\n4. Apply least privilege to inter-zone rules and separate management access from user traffic.\n5. Check resilience and monitoring: avoid single points of failure, log allowed/denied flows, and plan secure remote access.\n6. Explain how the revised layout limits lateral movement and what trade-offs it introduces.

## Notes to keep

Record each task, the exact command/action, result, and evidence. Keep investigations and testing within the TryHackMe environment.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Secure%20Network%20Architecture%22)
