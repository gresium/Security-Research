# Incident Response Fundamentals

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**When is an isolated host ready to return to service?**

## Evidence review

1. Build a timeline from the earliest confirmed event through the last observed harmful action. Mark when connectivity or telemetry stopped. Silence after isolation can mean that monitoring was interrupted.
2. Compare the entry point, affected identities and persistence findings with the eradication record. Check that restoration used an approved baseline and that expected business services work.

## When to declare recovery

> **Illustrative evidence** · An infected endpoint has been isolated and the malicious file removed.

1. Write the containment time beside the last known malicious activity. Confirm whether telemetry continued after isolation so silence can be interpreted.
2. Review the original entry point, affected identities and any persistence findings. Removing a single file addresses only one observed artifact.
3. Compare the restored system with the trusted baseline. Assign an owner to monitor for recurrence after reconnection.

**Interpretation** — Recovery requires evidence that the cause was addressed and normal service works. If telemetry stopped at isolation, restore visibility before declaring success.

## Assessment

> **Potential impact** · Reconnecting too early can restore the original conditions that caused the incident.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Define an owner for each recovery criterion and a monitoring period after restoration. |

## Retest

Verify the corrected entry condition, clean baseline, restored telemetry and business acceptance before closing the case.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
