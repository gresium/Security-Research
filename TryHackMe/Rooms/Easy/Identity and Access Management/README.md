# Identity and Access Management

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why did the employee retain access after a transfer?**

## Evidence review

1. Read the effective membership report. Expand the parent groups behind each entitlement and identify direct permissions outside those groups.
2. Compare the transfer effective date with membership removals and session issue time. A fresh role assignment does not automatically describe a session created before the transfer.

## Access after a department transfer

> **Illustrative evidence** · An employee moves from payroll to support but still sees payroll reports.

1. Open the user’s effective membership report and trace each payroll grant back through parent groups. Include direct assignments too.
2. Compare membership changes with the transfer date and the session issue time. An older session may still carry former entitlements.
3. Review a fresh access decision for payroll and another for support. A successful removal should preserve the new role’s intended access.

**Interpretation** — If payroll access persists, distinguish a direct grant from stale application authorisation before changing additional groups.

## Assessment

> **Potential impact** · A transferred user may retain access to former department records beyond the business need.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Link joiner, mover and leaver events to entitlement review and appropriate session refresh. |

## Retest

Review fresh decisions for former payroll access and new support duties. The former should be denied while the latter remains functional.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room explains how organizations manage digital identities, authentication, authorization, lifecycle, and access reviews. It connects account governance to least privilege and auditability.

## Walkthrough
1. **Identify principals and resources.** List human users, service accounts, groups, applications, and the data/actions they can access.
2. **Separate identity from authentication and authorization.** Identity names the principal; authentication proves control of it; authorization determines permitted actions.
3. **Follow the lifecycle.** Provision access for a business need, change it when roles change, and promptly deprovision it when no longer needed.
4. **Apply least privilege.** Use role/group-based access, avoid standing admin rights, and use just-in-time elevation for sensitive tasks.
5. **Strengthen authentication.** Require MFA for privileged and remote access, protect recovery methods, and use strong credential policies.
6. **Review and monitor.** Periodically recertify access, monitor privileged actions, and remove stale accounts, keys, and tokens.
7. **Consider service identities.** Scope tokens, rotate secrets, store them in a vault, and avoid interactive use of service accounts.

## Evidence
For a scenario, record user, role, resource, requested action, policy decision, and audit event. IAM is effective only when permissions are enforced at the resource.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
