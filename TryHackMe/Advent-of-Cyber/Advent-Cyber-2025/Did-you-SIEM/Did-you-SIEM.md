# Day 3 — Did you SIEM?

**Room:** Did you SIEM?  
**Focus:** Splunk  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I started in Splunk's Search & Reporting app and selected the `main` index. To scope the search to the web data, I used:

```spl
index=main sourcetype="web_traffic"
```

I compared `client_ip` counts to spot the outlier, then used a one-day timechart to identify the busiest date. Searching the `user_agent` field for Havij gave the scanner-event count. To investigate traversal, I narrowed the results to the suspected source and URLs containing `..`.

For the firewall question, I pivoted from web events to allowed firewall records and summed `bytes_transferred` for the compromised host and C2 destination:

```spl
sourcetype=firewall_logs src_ip="10.10.1.5" dest_ip="198.51.100.55" action="ALLOWED"
| stats sum(bytes_transferred) by src_ip
```

This combined the web-server evidence with outbound network evidence rather than treating the web requests alone as proof of exfiltration.

## Answers and findings

- - Attacker IP: `198.51.100.55`
- - Peak date: `2025-10-12`
- - Havij user-agent events: `993`
- - Path-traversal attempts: `658`
- - Bytes transferred to C2: `126167`

## What I learned

Splunk is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
