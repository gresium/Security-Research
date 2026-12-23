# Defensive Security Intro

[Easy rooms](../) · [TryHackMe room](https://tryhackme.com/room/dsicyber1013n3) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which alert deserves escalation?**

## Evidence review

1. Open the alert and read the rule condition before its severity. Identify whether it describes an attempted action, successful action or unusual pattern. Record the underlying event ID.
2. Open the raw event and compare the host, principal and result with the alert summary. Expand the timeline on both sides. A new forwarding rule after an unusual sign-in warrants a different decision from an isolated location change.

## From alert to decision

> **Illustrative evidence** · 09:01 Zurich laptop L7 · 09:04 London laptop L7 · 09:05 VPN exit London

1. Open the alert details and copy the event times, timezone and device IDs. The dashboard may show processing time instead.
2. Compare the second source IP with the VPN gateway inventory. Country labels describe an IP address and can change while the laptop stays put.
3. Open the VPN session history and check its start time. A gateway listed at 09:05 only explains 09:04 if the tunnel already existed.

**Interpretation** — The shared device ID supports a VPN explanation. Without a matching tunnel at 09:04, keep the case open and check sign-in factors and subsequent account activity.

## Assessment

> **Potential impact** · A geographic alert without device context can interrupt legitimate work or conceal a genuine takeover among false alarms.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Enrich the alert with device registration, VPN assignment and subsequent account activity. |

## Retest

Compare a known VPN session with a new device and unexpected forwarding rule. The second case should preserve its escalation evidence.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
