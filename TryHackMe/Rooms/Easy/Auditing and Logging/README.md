# Auditing and Logging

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

## A setting is enabled but no audit event appears

**Practice scenario** · A policy console shows successful auditing enabled while the investigation concerns a denied action.

1. Identify whether the expected event describes success or failure. Match that outcome to the exact audit subcategory in effective policy.
2. Inspect the local event log for the same interval before opening the central dashboard. This separates event generation from transport.
3. Compare the channel and event ID with the collector subscription. If the record arrived, verify the search timezone and field mapping.

**How to verify** · No local event suggests a generation or retention issue. A local event missing centrally shifts the investigation to forwarding or ingestion.

[Back to Easy rooms](../README.md)
