# AI Forensics

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

AI-assisted forensic triage with verification against host artifacts. A SOC investigation that uses AI-assisted search to examine host records and validate an incident handover. The key skill is checking each AI-generated claim against the underlying evidence; the room also introduces an optional Velociraptor workflow.


## Tools and how to use them

room investigation interface, supplied host records/artefacts, optional Velociraptor.

## Room workflow

1. Read the handover and extract its claims, hosts, accounts, and time range. Treat every claim as a lead, not a verified fact.\n2. Search the room's host records/artifacts for each claim; use the assistant's “Ask the Artefacts” workflow if present and ask narrow, evidence-focused questions.\n3. Validate each answer by opening the underlying artifact/event and noting its source, timestamp, and host.\n4. Build a timeline and identify evidence that confirms or contradicts the handover.\n5. If using optional Velociraptor, run only the room's collection/query against the provided endpoint and verify results in the artifact view.\n6. Submit conclusions with citations to artifacts; note AI uncertainty and any evidence not found.

## Notes to keep

Record each task, the exact command/action, result, and evidence. Keep investigations and testing within the TryHackMe environment.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22AI%20Forensics%22)
