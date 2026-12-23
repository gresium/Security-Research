# Day 22 — Command & Carol

**Room:** Command & Carol  
**Focus:** C2 detection  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I converted the supplied packet capture into Zeek logs, imported those logs into a RITA database, and opened the analysis view:

```bash
zeek readpcap pcaps/rita_challenge.pcap zeek_logs/rita_challenge
rita import --logs zeek_logs/rita_challenge/ --database ritachallenge
rita view ritachallenge
```

I searched the results for the suspicious domain and checked prevalence, connection count, beacon score, duration, and source host. The prevalence value answers how many hosts contacted the destination; connection count shows repeated sessions for an individual pair. I used RITA's filter syntax to narrow by destination and beacon score and sort by duration. Finally, I filtered on the source host to inspect the destination port.

## Answers and findings

- - Hosts communicating with malhare.net: 6
- - Threat modifier for number of hosts: prevalence
- - Highest connections to rabbithole.malhare.net: 40
- - Filter: `dst:rabbithole.malhare.net beacon:>70 sort:duration-desc`
- - Port from 10.0.0.13: 80

## What I learned

C2 detection is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
