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

The old entitlement may come from a nested group, a direct grant or a session issued before the change.

**How to verify** · Trace the effective permission back to its source. Verify payroll access is removed and support access still works after session refresh.

[Back to Easy rooms](../README.md)
