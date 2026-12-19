# Day 6 — Egg-xecutable

**Room:** Egg-xecutable  
**Focus:** Malware analysis  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I used the supplied Windows analysis tools on the training sample `HopHelper.exe`. For static analysis, I opened it in PEStudio and reviewed the file footprint for its SHA-256 value, then checked the Strings view and sorted toward the end of the file to locate the embedded flag.

For dynamic analysis, I took a first registry snapshot in Regshot, ran the sample in the isolated lab while ProcMon captured activity, then took a second snapshot and compared them. The new Run key showed how the program attempted to persist after reboot. In ProcMon, I filtered to the sample's process and TCP-related operations to see how it communicated. The observed traffic used HTTP and pointed to the sandbox web panel.

I kept the static findings separate from runtime behaviour: the hash and strings came from the file itself; the registry and TCP evidence came from executing it in the sandbox.

## Answers and findings

- - SHA-256: `F29C270068F865EF4A747E2683BFA07667BF64E768B38FBB9A2750A3D879CA33`
- - Embedded string flag: `THM{STRINGS_FOUND}`
- - Persistence value: `HKU\\S-1-5-21-1966530601-3185510712-10604624-1008\\Software\\Microsoft\\Windows\\CurrentVersion\\Run\\HopHelper`
- - Network protocol: HTTP
- - Sandbox panel: `http://breachblocker-sandbox/`

## What I learned

Malware analysis is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
