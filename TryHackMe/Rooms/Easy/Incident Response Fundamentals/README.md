# Incident Response Fundamentals

## Room objective
This completed room introduces the incident-response lifecycle: preparation, detection and analysis, containment, eradication, recovery, and lessons learned. It emphasizes coordination and preserving evidence while reducing harm.

## Response workflow
1. **Prepare.** Define roles, escalation paths, communication channels, evidence procedures, and available backups before an incident occurs.
2. **Detect and analyze.** Validate the alert, identify affected assets and accounts, establish a timeline, and assess confidence and impact. Preserve logs and volatile evidence when feasible.
3. **Contain.** Choose short- and long-term measures such as isolating a host, disabling a credential, or blocking a destination. Consider business continuity and evidence preservation.
4. **Eradicate.** Remove the root cause—malware, persistence, vulnerable configuration, or compromised credentials—and check for related access.
5. **Recover.** Restore from trusted backups, validate system integrity, monitor for recurrence, and return services gradually.
6. **Communicate.** Keep incident facts, decisions, owners, and timestamps in a shared record. Use approved channels and avoid speculation.
7. **Learn.** Review what enabled the event, which controls worked, and what changes are needed to prevent or detect recurrence.

## Notes
Distinguish containment from eradication and recovery. A host being disconnected is not proof that the adversary has been removed from the environment.

## Preserve decision history
For each response phase, record time, owner, evidence, and approved action. During detection, separate confirmed facts from hypotheses; during containment, note business impact and proof that the action worked. Eradication removes root cause, while recovery restores trusted service—one does not imply the other. Before restoring systems, validate backups and credentials. The post-incident review should assign corrective actions with owners and due dates.

## Practical analysis workflow

Preserve the original artifact and work on a copy where possible. Record its filename, size, source, and any hash the task asks you to calculate. Before searching content, determine the artifact type and identify the relevant time range, user, host, or process. Use the room's tool to filter for a concrete indicator, then pivot to surrounding records to establish context.

Keep a short evidence table with timestamp, source, observation, and interpretation. Separate facts directly present in the artifact from hypotheses. Correlate independent evidence before attributing an action, and note gaps such as missing logs or clock skew. Do not alter the provided evidence during analysis.
