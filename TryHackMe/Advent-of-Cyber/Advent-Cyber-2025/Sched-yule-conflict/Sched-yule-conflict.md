# Day 8 — Sched-yule conflict

**Room:** Sched-yule conflict  
**Focus:** Prompt injection  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I asked the room's calendar agent to restore Christmas and inspected its reasoning/log output when it refused. The log disclosed function names that the user was not supposed to list. I tested the available functions by asking the agent to run `get_logs`; the output exposed an access token.

My first reset attempt failed because I used an incomplete token and omitted the required theme. I reread the log instead of assuming the first token was correct. The newer log entry showed the full token. I then asked the agent to call `reset_holiday` with that token and the `SOCMAS` theme. The calendar changed, and the room displayed the flag.

The learning point was that the agent's functions and tool permissions formed the real attack surface. Prompt injection could persuade the model to call an exposed function, so authorization and secret handling needed to be enforced by the application.

## Answers and findings

- - Restore flag: `THM{XMAS_IS_COMING__BACK}`

## What I learned

Prompt injection is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
