# Day 13 — Neighbourhood Watch

**Room:** SOC fundamentals and SIEM triage  
**Status:** Completed

---

## Objective

I used the room's SIEM evidence to decide which activity was expected, which controller events needed escalation, and what I could responsibly claim in the hand-off.

## 1. Separate the SOC terms

I kept the evidence types distinct while reading the room:

- An **event** is something that happened.
- A **log** is a stored record of events.
- A **detection rule** identifies activity that may deserve review.
- An **alert** brings that activity to an analyst's attention.
- An **incident** is a security problem confirmed through investigation.

An alert is a lead to investigate; it does not automatically prove an incident.

## 2. Check the generator alert against the schedule

I compared the generator alert with the maintenance schedule shown in the room. The timing matched a planned check, so I closed that alert as expected activity. The schedule provided the context that made the event understandable.

## 3. Reconstruct the controller timeline

I read the grid-controller entries in time order and pinned the two entries that mattered to the hand-off:

- At **08:13**, the controller contacted the unapproved destination **10.10.24.19** three times.
- At **08:14**, its heartbeat stopped.

The earlier timeline also showed an approved destination at 08:11 and a test-account sign-in at 08:12. Those details gave context, but the test account did not identify the person at the keyboard.

## 4. Choose an evidence-based action

The unapproved connection followed by the lost heartbeat was enough to escalate for investigation. The evidence did not prove who caused the activity or why, so I did not name an actor or claim a confirmed attack. I kept the observation and the inference separate in the hand-off.

## What I learned

A good SOC hand-off tells the next analyst what happened, when it happened, and what still needs checking. It should preserve the evidence without claiming more than the logs support.

## Flag

`THM{EV1DENCE_B4_CL41MS}`

---

<div align="center">

**Author | Gresa Hisa**

</div>
