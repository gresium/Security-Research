# SOC Fundamentals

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