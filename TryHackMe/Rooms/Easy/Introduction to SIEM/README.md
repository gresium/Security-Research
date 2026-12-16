# Introduction to SIEM

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

centralized event search and alert investigation in a SIEM. Explains how a SIEM centralizes, normalizes, and correlates logs from multiple sources. It introduces alerting and why centralized monitoring helps SOC analysts investigate activity.


## Tools and how to use them

room SIEM dashboard and supplied log/event sources.

## Room workflow

1. Open the SIEM lab and identify the index/data source named in the task. Check the available fields and time range first.\n2. Search the exact time window around the alert and filter by host, user, source IP, or event type.\n3. Compare related events across authentication, endpoint, and network sources to build a short timeline.\n4. Inspect the raw event behind each result; normalized fields can omit useful context.\n5. Answer with the event/field that supports each conclusion and distinguish a true positive from a false positive.\n6. Note how query scope, missing logs, and time normalization affect the investigation.

## Notes to keep

Record each task number, the command/action, and the evidence behind your answer. Use only the files, accounts, and infrastructure supplied by the room.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Introduction%20to%20SIEM%22)
