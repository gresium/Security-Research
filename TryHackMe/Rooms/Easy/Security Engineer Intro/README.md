# Security Engineer Intro

## Room objective
This completed room introduces the role of a security engineer: designing, implementing, and validating controls across systems and services. It distinguishes proactive engineering from incident response and one-time penetration testing.

## Walkthrough
1. **Identify the system and assets.** Determine what the service does, who uses it, and which data or operations need protection.
2. **Review architecture.** Map users, applications, networks, data stores, and trust boundaries. Identify where authentication, authorization, encryption, and logging are enforced.
3. **Translate risks into requirements.** Convert a threat into a measurable requirement, such as restricting administrative access or recording privileged changes.
4. **Select controls.** Use layered controls that fit the system: secure defaults, least privilege, segmentation, patching, monitoring, backups, and incident procedures.
5. **Validate implementation.** Test that controls work and do not rely only on design documents. Check expected behavior and failure cases.
6. **Communicate trade-offs.** Explain residual risk, operational impact, owners, and follow-up actions.

## Engineering mindset
Security engineering is continuous. Controls can drift, dependencies change, and new attack paths emerge. Track the asset, configuration, evidence, and owner so remediation remains actionable.

## Engineering review example
For a proposed service, list users, data, entry points, and dependencies. Draw trust boundaries, then assign controls: authentication at identity boundary, authorization at each resource, encryption for data in transit/at rest, and logging for sensitive changes. Convert controls into tests—for example, verify a standard user cannot invoke an admin API. Track a control owner and residual risk. This makes security requirements measurable and maintainable.

## Designing a useful security control

**Practice scenario** · A team wants every privileged account to use MFA.

1. Export the privileged identity inventory and remove duplicate assignments by account ID. One administrator can hold multiple roles.
2. Compare each unique account with the effective login policy. Record enrolled, enforced and exempt separately.
3. Calculate enforced accounts divided by all in-scope accounts. Include an owner and review date beside every exemption.

**How to verify** · If 20 accounts enrolled but only 18 require MFA, effective coverage is 90%. Reporting enrolment would conceal the gap.

[Back to Easy rooms](../README.md)
