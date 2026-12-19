# Day 01 — Who's Home?

**Room:** Windows user accounts and event logs  
**Status:** Completed

---

## Objective

I checked the Windows workstation's accounts and security history to understand who could use it and what account activity had taken place. I used the account list for the current state and Security events for the history.

## 1. Check the accounts on the workstation

I opened the local user and group management view and reviewed the local accounts. I treated this as an inventory, not as proof that an account was malicious. An account can be legitimate even if its name is unfamiliar, so I used the event log to look for evidence of when it appeared and whether it had logged in.

## 2. Review the Security log

In **Event Viewer**, I opened **Windows Logs → Security**. I filtered the log by event ID instead of reading every entry:

- **4720** records a user account creation.
- **4624** records a successful logon.

For event 4720, I checked the account name and the event time. For event 4624, I checked the account and the logon details to see which user had signed in. The event record is more useful than the event ID alone: I read the details pane to identify the subject and target account.

## 3. Compare current state with history

I compared the account list with the account-creation and successful-logon records. The account list answered “what accounts exist now?”; event 4720 helped answer “when was an account created?”; event 4624 showed successful use. I used those together to decide which activity the room wanted me to investigate.

I did not treat a successful logon by itself as proof of compromise. The useful finding came from matching the account and event details to the scenario.

## What I learned

Filtering by event ID makes a large Security log manageable. Current account state and historical events answer different questions, so I need both before deciding whether an account or logon is unusual.

---

<div align="center">

**Author / Gresa Hisa**

</div>
