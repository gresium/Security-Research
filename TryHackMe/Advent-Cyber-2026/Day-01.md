# Day 01 — Who's Home?

**Room:** Windows user accounts and event logs  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

The first lab introduced Windows as an investigation source. The task was to check who had access to the workstation and use account and log information to identify activity that did not fit.

## Investigation notes

I started with the local account list and compared the accounts with the story and expected users. A Windows account can exist for a legitimate reason, so the account name alone is not enough to call it suspicious. The useful questions are who created it, when it was used, and whether those actions match the system's normal activity.

I then used **Event Viewer** to look at the Windows Security log. The event IDs that mattered were:

- **4720** — a user account was created.
- **4624** — a logon succeeded.

The account list gave me the current state; the event log gave me part of the history behind it. Putting those together made it possible to distinguish an existing user from a newly created or unexpectedly used account.

## What I took away

Windows logs are much more useful when I filter for a specific event type instead of scrolling through everything. Account creation and successful logon events are a good starting point when investigating who is using a machine.

The main lesson was to check evidence before changing anything. First establish which account is out of place, then take the action the lab asks for.

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
