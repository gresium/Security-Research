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

## Practical analysis workflow

Treat each scenario as a small risk assessment. Identify the asset, the actor, the action, and the security property at stake; then map the evidence to confidentiality, integrity, or availability. Distinguish a weakness from a threat and from the resulting business impact. State assumptions explicitly instead of treating every risk as equally likely.

For each proposed control, name who owns it, how it reduces likelihood or impact, and what evidence would show that it works. Prefer layered controls: prevention, detection, response, and recovery. In a real assessment, record scope and authorization before testing, preserve evidence, and avoid collecting personal data that is not needed.
