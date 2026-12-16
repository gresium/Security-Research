# Splunk Basics - Did you SIEM?

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

SPL searches and a web-attack investigation in Splunk. Introduces log ingestion, field extraction, and SPL searches in Splunk. The investigation follows suspicious web activity through logs to identify attacker behavior and reconstruct an attack sequence.


## Tools and how to use them

Splunk Search & Reporting, indexed room logs, SPL.

## Room workflow

1. Open Splunk and select the index/time range provided by the task; begin with a broad search such as `index=<INDEX>`.
2. Inspect available fields and raw events. Filter by source IP, URI, status code, or User-Agent as tasks specify.
3. Use SPL commands such as `stats count by <field>`, `timechart`, and `sort` to summarize bursts and build a timeline.
4. Trace directory enumeration, login attempts, and suspicious web requests across the relevant sources.
5. Verify each conclusion by opening raw events and checking timestamps and fields.
6. Record each SPL query and evidence; account for timezone and missing fields.

## Notes to keep

Record the task, the exact command/request, the result, and the evidence that supports your answer. Use only the assigned room assets and scope.

## Reference

[Official TryHackMe room](https://tryhackme.com/room/splunkforloganalysis-aoc2025-x8fj2k4rqp)
