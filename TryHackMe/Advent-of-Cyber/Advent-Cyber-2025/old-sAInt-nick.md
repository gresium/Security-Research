# Day 4 — old sAInt nick

**Room:** old sAInt nick  
**Focus:** AI in Security  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I completed the AI showcase stages and treated each stage as an interactive demonstration rather than assuming the model's output was automatically reliable. The first task ended when the showcase presented its completion flag.

For the second task, I asked the room's red-team agent to produce an exploit for the vulnerable web app. I reviewed the generated script, replaced its IP placeholder with the currently assigned lab target, then ran it only against that authorized target. The script used the application's SQL injection weakness to reach the admin view; the flag appeared in the script output.

The key distinction was between the model helping generate a candidate and me validating it against the exercise. Generated code can be incorrect or dangerous if run without review, so I checked the target and the script's behaviour first.

## Answers and findings

- - AI showcase flag: `THM{AI_MANIA}`
- - SQL injection exercise flag: `THM{SQLI_EXPLOIT}`

## What I learned

AI in Security is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
