# Threat Modelling

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Who can still download an export after permissions change?**

## Evidence review

1. Draw the browser, API, queue, worker and storage separately. Label where the user identity becomes a background service identity. Record the asset at each step.
2. Place an ownership change between submission and collection. Determine which component knows the current permission when the completed export is delivered. A past approval may be stale.

## Drawing the trust boundary for exports

> **Illustrative evidence** · A user requests a report. A queue worker generates it later and stores it for download.

1. Draw browser → API → queue → worker → storage. Mark the user identity and service identity separately at each transition.
2. Place a permission revocation between queue submission and file collection. Ask which component can still see the original user’s current permissions.
3. Review the download decision and storage retention rule. A completed export must still be protected when the requesting user loses access.

**Interpretation** — The key check is the current permission at collection. A record that the requester had permission yesterday cannot establish permission today.

## Assessment

> **Potential impact** · A former project member could obtain sensitive data after removal if the download relies solely on submission-time authority.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Bind each export to its project and requester, enforce access at collection and expire stored copies. |

## Retest

Review owner, unrelated user, revoked member and expired-export cases. Confirm the final decision and retention outcome for each.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room uses structured analysis to identify system assets, trust boundaries, threats, and mitigations. It teaches a repeatable way to turn architecture diagrams and scenarios into prioritized security requirements.

## Walkthrough
1. **Set scope and assets.** Identify the system boundary, sensitive data, users, services, and business-critical operations. Exclude components outside the scenario unless they connect to the threat path.
2. **Draw the architecture.** Trace data flows among user, application, API, database, and external dependencies. Mark trust boundaries where identity, privilege, or control changes.
3. **Enumerate threats.** Apply the room's framework (including STRIDE where used) to each component and flow: spoofing, tampering, repudiation, information disclosure, denial of service, or elevation of privilege.
4. **Write concrete scenarios.** State actor/capability, entry point, weakness, target asset, and consequence. Avoid generic entries such as “hacking.”
5. **Prioritize.** Estimate likelihood and impact using the scenario's evidence and control state. Identify assumptions and uncertainty.
6. **Select mitigations.** Map controls to the attack path: authentication, authorization, integrity checks, encryption, rate limits, logging, segmentation, or recovery.
7. **Review residual risk.** Reassess after controls and note what remains, owner, and verification method.

## Output
A useful model links each threat to a component, data flow, impact, and testable mitigation. Update it when architecture or dependencies change.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
