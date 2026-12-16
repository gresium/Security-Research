# Splunk Basics - Did you SIEM?

**Difficulty:** Medium  
**Platform:** TryHackMe  
**Room:** [Splunk Basics - Did you SIEM?](https://tryhackme.com/room/splunkforloganalysis-aoc2025-x8fj2k4rqp)

## What you learn

This Advent of Cyber 2025 investigation uses Splunk to ingest and parse custom logs, extract fields, and investigate how ransomware reached the Best Festival Company. The room dataset is already ingested; the investigation begins with the `main` index and reconstructs attacker activity from the provided events.

## Tools

- TryHackMe Splunk lab machine and browser UI
- Splunk Search & Reporting
- SPL (Search Processing Language)
- The room's pre-ingested log datasets

## Room workflow

1. Start the lab machine and wait for Splunk to load. Open the web interface at the lab URL shown in the connection card.
2. Select **Search & Reporting**, set the time picker to **All time**, and begin with `index=main` to confirm the data is available.
3. Inspect the two datasets and raw events before building conclusions. Identify which fields Splunk has extracted automatically and which require a custom field extraction in the task.
4. Follow the room's parsing instructions to extract the requested fields, then use SPL filters to narrow events by time, source, destination, URI, or other task-specific values.
5. Build the incident sequence from the logs. Use aggregations such as `stats` or `timechart` only after confirming the relevant field names and event format.
6. Open raw events to validate each result and answer from the exact field/value requested. If the instance returns a gateway error, allow the VM more time to finish booting before retrying.

## Investigation notes

Save each SPL query beside the finding it supports. Keep the chosen time range and field extraction visible in your notes so the result can be reproduced.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/splunkforloganalysis-aoc2025-x8fj2k4rqp)
- [TryHackMe Advent of Cyber 2025 module](https://tryhackme.com/module/aoc-2025-kra8blxfpajw0vn6)