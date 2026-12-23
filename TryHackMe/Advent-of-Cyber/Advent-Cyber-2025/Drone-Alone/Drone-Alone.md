# Day 15 — Drone Alone

**Room:** Drone Alone  
**Focus:** Web attack forensics  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I used Splunk to correlate Apache access activity with Windows Sysmon process events. I first searched Sysmon records for command execution associated with `cmd.exe` and `whoami`:

```spl
index=windows_sysmon *cmd.exe* *whoami*
```

That exposed the reconnaissance executable. I then pivoted to the Apache access index and searched for command-injection indicators such as `cmd.exe`, PowerShell, and `Invoke-Expression`. I displayed the timestamp, host, client IP, path, query string, and status so the HTTP request could be correlated with the process evidence.

The two questions recorded in my walkthrough identify the executable used for reconnaissance and the program the attacker attempted to invoke through command injection. I kept the request evidence distinct from proof that a command actually completed.

## Answers and findings

- - Reconnaissance executable: `whoami.exe`
- - Executable attempted through command injection: `PowerShell.exe`
- - The available captured walkthrough lists these two answer fields.

## What I learned

Web attack forensics is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
