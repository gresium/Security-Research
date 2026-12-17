# Defensive Security Intro

**Difficulty:** Easy  
**Platform:** TryHackMe

## Room overview

Introduces defensive security and the work of security operations teams. It covers monitoring, alert handling, and the controls defenders use to reduce and investigate attacks.

## What the room teaches

Introduces defensive security and the work of security operations teams. It covers monitoring, alert handling, and the controls defenders use to reduce and investigate attacks.


## Tools and how to use them

room dashboard, event timeline, alert details.

## Room workflow

1. Start the guided SOC simulation and read the alert summary before opening artifacts.
2. Identify the affected user, host, time window, and alert rule.
3. Review the associated event/log records; separate observed evidence from assumptions.
4. Build a short timeline and determine whether the activity is benign, suspicious, or confirmed malicious using the room evidence.
5. Choose the response/escalation option requested by the task and explain the evidence behind it.
6. Note the control that could prevent or detect the activity and what additional log source would help.

## Notes to keep

- Record each task number, the exact command or interface action, and the evidence that supports your answer.
- Replace example placeholders with the values provided by this room; do not test systems outside the lab.

## Reference

[Official TryHackMe room](https://tryhackme.com/room/dsicyber1013n3)

## From alert to decision

**Practice scenario** · A login appears to come from another country five minutes after a local session.

Compare the source with corporate VPN exits and check device identity. A VPN can change apparent location instantly.

**How to verify** · Look for a new device followed by an unexpected mailbox rule. Record which observation changed the priority.

[Back to Easy rooms](../README.md)
