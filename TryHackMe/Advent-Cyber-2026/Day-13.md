# Day 13 — Neighbourhood Watch

**Room:** SOC fundamentals and SIEM triage  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I followed records from collection through alert triage and prepared an evidence-based hand-off for the next analyst.

## Investigation notes

The room separated the main SOC terms:

- An **event** is one thing that happened.
- A **log** is a stored record of events.
- A **detection rule** identifies activity worth review.
- An **alert** is a signal for an analyst to investigate.
- An **incident** is a confirmed security problem.

I first compared the generator alert with the maintenance schedule. The event matched a planned check, so the alert was closed as expected activity.

For the grid controller, I read the timeline in order. The 08:11 update went to an approved destination. At 08:12 a test account signed in, which was useful context but did not identify the person at the keyboard. At 08:13 the controller contacted the unapproved IP `10.10.24.19` three times. At 08:14 its heartbeat stopped. I pinned the repeated connection and the following heartbeat loss, then escalated for further investigation rather than claiming a confirmed attack or naming an actor without evidence.

## What I took away

A hand-off should separate what the logs show from what I infer. The evidence supported a strong lead; it did not establish who caused the activity or why.

## Flag

`THM{EV1DENCE_B4_CL41MS}`

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
