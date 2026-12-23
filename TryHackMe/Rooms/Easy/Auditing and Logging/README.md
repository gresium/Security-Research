# Auditing and Logging

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Where did the expected audit event disappear?**

## Evidence review

1. Identify the requested outcome and match it to the effective audit subcategory. Success logging and failure logging can be enabled independently.
2. Check the original host channel, collector subscription and central search in that order. Use event ID, time and host consistently. Locate the first stage where the expected record is absent.

## A setting is enabled but no audit event appears

> **Illustrative evidence** · A policy console shows successful auditing enabled while the investigation concerns a denied action.

1. Identify whether the expected event describes success or failure. Match that outcome to the exact audit subcategory in effective policy.
2. Inspect the local event log for the same interval before opening the central dashboard. This separates event generation from transport.
3. Compare the channel and event ID with the collector subscription. If the record arrived, verify the search timezone and field mapping.

**Interpretation** — No local event suggests a generation or retention issue. A local event missing centrally shifts the investigation to forwarding or ingestion.

## Assessment

> **Potential impact** · A central search returning zero rows may conceal incomplete collection rather than a quiet environment.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Validate effective audit policy and track forwarding health for the required event categories. |

## Retest

Review an approved successful and denied operation in a test environment. Trace both to their expected destinations and verify the recorded identities.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room explains audit records, logging controls, and how system activity can be traced to users and events. It focuses on accountability and the quality of evidence used in investigations.

## Walkthrough
1. **Identify audit requirements.** Determine which actions must be attributable: authentication, privilege changes, data access, configuration changes, and administrative operations.
2. **Review event content.** A useful record includes actor, action, target, timestamp, outcome, source, and correlation identifier where appropriate.
3. **Check time and integrity.** Systems need synchronized clocks; logs should be access-controlled, centralized, and protected from alteration.
4. **Correlate activity.** Link records across identity, host, application, and network sources. Validate that timestamps and identifiers refer to the same activity.
5. **Investigate gaps.** Look for disabled logging, missing agents, retention limits, and unexpected log clearing. Treat gaps as uncertainty rather than proof of tampering.
6. **Improve alerting.** Use high-signal rules for privileged or unusual actions and route them to an owner with a response playbook.

## Notes
Keep raw event references, query, time range, and interpretation. Audit logs support accountability but should not contain unnecessary sensitive data such as passwords or full tokens.

## Audit record quality
For each important event, verify actor, action, target, timestamp/timezone, outcome, source, and correlation ID. Check whether logs are centrally collected and whether users/admins can alter them. Correlate an action across identity, host, and application sources. If an event is missing, check collection/retention first before inferring tampering. Avoid storing passwords or full tokens in logs; protect access and define retention.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
