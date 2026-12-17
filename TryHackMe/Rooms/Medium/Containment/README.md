# Containment

## Room objective
This completed incident-response room focuses on limiting an active incident while preserving evidence and maintaining essential business operations. The correct containment action depends on confirmed scope, ongoing activity, and operational impact.

## Decision workflow
1. **Establish current facts.** Identify affected hosts, accounts, data, network connections, and whether the activity is ongoing. Separate verified evidence from unconfirmed reports.
2. **Choose an immediate control.** Depending on the room scenario, isolate an endpoint, disable a compromised account/token, block a confirmed indicator, or segment a network. Select the narrowest action that stops current harm.
3. **Preserve evidence.** Before powering off or wiping a system, consider volatile data and logs. Capture relevant records when it is safe and feasible; document who approved the action.
4. **Assess business consequences.** A broad block or shutdown may interrupt critical services. Coordinate with system owners and consider a temporary workaround.
5. **Verify containment.** Check whether the suspicious access or traffic has stopped and whether related accounts/hosts remain affected. Containment of one indicator does not prove the attacker has lost all access.
6. **Plan next phases.** Track eradication, credential rotation, recovery, monitoring, and communications as separate actions.

## Decision record
Document action, scope, time, owner, rationale, side effects, and verification. Do not confuse containment with eradication or recovery.

## Isolation with an active cloud session

**Practice scenario** · A laptop is disconnected but its user account continues downloading cloud files.

Network isolation controls the endpoint. A session already active elsewhere can continue independently.

**How to verify** · Coordinate endpoint isolation and session revocation. Compare the last successful cloud action with the revocation time and preserve evidence of any later activity.

[Back to Medium rooms](../README.md)
