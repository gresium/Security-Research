# Identity and Access Management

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

## Access after a department transfer

**Practice scenario** · An employee moves from payroll to support but still sees payroll reports.

1. Open the user’s effective membership report and trace each payroll grant back through parent groups. Include direct assignments too.
2. Compare membership changes with the transfer date and the session issue time. An older session may still carry former entitlements.
3. Review a fresh access decision for payroll and another for support. A successful removal should preserve the new role’s intended access.

**How to verify** · If payroll access persists, distinguish a direct grant from stale application authorisation before changing additional groups.

[Back to Easy rooms](../README.md)
