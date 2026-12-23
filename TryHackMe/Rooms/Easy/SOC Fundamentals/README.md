# SOC Fundamentals

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How should a first-line analyst hand off a high-priority alert?**

## Evidence review

1. Read the actual triggering event behind the queue label. Copy the affected identity, device, event time and outcome. Identify why that identity matters to the business.
2. Compare recent activity with the normal device record. Check which follow-on actions succeeded. Distinguish a sensitive account being targeted from a confirmed sensitive operation.

## Building a useful escalation

> **Illustrative evidence** · A queue contains a high-severity sign-in alert for a finance administrator.

1. Open the sign-in event behind the alert. Copy the account, device, time and authentication outcome rather than repeating the severity label.
2. Compare the device with previous approved activity. Review subsequent finance actions because the account’s business permissions determine potential impact.
3. Write a handover with the confirmed sign-in, unresolved ownership question and requested check for the finance team.

**Interpretation** — A useful escalation might say that a new device accessed finance at 09:10 and payment activity remains unverified. Avoid claiming payment fraud without transaction evidence.

## Assessment

> **Potential impact** · An escalation containing only a severity label forces the next analyst to restart the investigation.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Lead the handover with the confirmed event, the remaining uncertainty, the evidence reference and a specific requested decision. |

## Retest

Give another analyst the handover without the original dashboard. They should be able to locate the event and explain the next decision.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room explains the purpose of a Security Operations Center, common analyst responsibilities, alert triage, escalation, and the relationship between monitoring tools and incident response.

## Analyst workflow
1. **Receive and prioritize.** Read the alert rule, severity, affected asset, user, and time. Confirm whether the asset is critical and whether the event is still active.
2. **Validate the signal.** Review raw logs and related telemetry rather than relying on the alert title. Determine whether the event is expected, suspicious, or confirmed malicious.
3. **Build context.** Search for preceding and following activity, related accounts, host process events, and network connections. Normalize time zones and preserve query results.
4. **Assess impact and scope.** Identify affected systems and data, privilege level, and possible lateral movement. State known facts separately from hypotheses.
5. **Respond or escalate.** Follow playbooks for containment and evidence collection. Escalate when impact or uncertainty exceeds the analyst's authority.
6. **Document closure.** Record evidence, actions, owner, outcome, and follow-up detection or hardening work.

## SOC measures
Use meaningful metrics such as time to acknowledge, validate, contain, and recover, while accounting for alert quality. A high alert count is not the same as effective detection.

## Analyst case notes
Capture alert ID, time, rule logic, host/account, and severity. Validate from raw telemetry, correlate neighboring events, identify the affected asset's criticality, and assess whether activity is still ongoing. Escalate according to impact and playbook; do not take disruptive containment actions outside authority. A closure note should include evidence, classification, actions, owner, and follow-up. Measure detection quality and response outcomes, not just ticket volume.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
