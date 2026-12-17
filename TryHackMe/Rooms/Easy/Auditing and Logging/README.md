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

## Practical analysis workflow

Preserve the original artifact and work on a copy where possible. Record its filename, size, source, and any hash the task asks you to calculate. Before searching content, determine the artifact type and identify the relevant time range, user, host, or process. Use the room's tool to filter for a concrete indicator, then pivot to surrounding records to establish context.

Keep a short evidence table with timestamp, source, observation, and interpretation. Separate facts directly present in the artifact from hypotheses. Correlate independent evidence before attributing an action, and note gaps such as missing logs or clock skew. Do not alter the provided evidence during analysis.
