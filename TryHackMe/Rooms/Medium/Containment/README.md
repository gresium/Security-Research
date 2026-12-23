# Containment

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why did cloud activity continue after the laptop was isolated?**

## Evidence review

1. Place the endpoint isolation action and subsequent cloud events on a UTC timeline. Use the action occurrence time rather than the later ingestion time.
2. Group account activity by redacted session and device references. Compare identity-provider revocation with the last accepted request. Distinguish new operations from transfers already in progress.

## Isolation with an active cloud session

> **Illustrative evidence** · A laptop is disconnected but its user account continues downloading cloud files.

1. Place device isolation and the last cloud download on a UTC timeline. Compare event time with ingestion time so delayed reporting is not mistaken for continued access.
2. Group cloud actions by anonymised session and device reference. An identity can remain active on another endpoint after network isolation.
3. Compare the identity provider’s revocation event with later access decisions. Check for legitimate background transfers already in progress.

**Interpretation** — Successful requests from another device after isolation require identity containment review. An event ingested late with an earlier occurrence time is different.

## Assessment

> **Potential impact** · Endpoint isolation alone may leave other active cloud sessions able to reach sensitive data.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Coordinate network containment with identity controls and preserve independent audit records for both. |

## Retest

Check the endpoint isolation confirmation, cloud revocation and later access decisions separately. Document any approved continuity exception.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
