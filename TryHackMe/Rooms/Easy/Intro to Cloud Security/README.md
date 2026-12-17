# Intro to Cloud Security

## Room objective
This completed room introduces cloud security risks and controls through the cloud shared-responsibility model. It covers how identities, data, network configuration, and service choices affect the security of cloud-hosted resources.

## Walkthrough
1. **Identify the cloud service model.** Determine whether the scenario uses IaaS, PaaS, or SaaS. This defines which controls the provider manages and which remain with the customer.
2. **Map assets and identities.** List data, workloads, service accounts, users, and administrative roles. Identify who can read, modify, deploy, or delete each resource.
3. **Review common exposure paths.** Check for public storage, overly permissive security groups, exposed management interfaces, default credentials, and unencrypted sensitive data.
4. **Apply identity controls.** Use MFA, role-based access, short-lived credentials, and least privilege. Avoid using a broad administrator identity for routine automation.
5. **Protect and monitor data.** Select encryption at rest and in transit, control key access, enable audit logs, and alert on unusual actions or public exposure.
6. **Plan resilience.** Consider backups, recovery testing, availability zones, and incident response. A backup that has not been restored in a test is not verified recovery.
7. **Complete the room scenarios.** For each question, state the customer/provider responsibility and the control that addresses the particular risk.

## Takeaway
Most cloud incidents result from identity or configuration mistakes at the customer-controlled layer. Verify effective permissions and exposure instead of relying on a product's secure-by-default marketing.

## Cloud review checklist
For each room scenario, identify account/subscription, identity, resource, data, network path, and audit source. Verify who can create or modify a resource, whether it is publicly reachable, and whether keys are stored in a managed secret store. Encryption settings do not compensate for public access or an over-privileged role. Map each issue to one responsible control owner, then specify how the change will be verified—effective permissions, access test, log event, or restore test.

## Who can read a cloud object?

**Practice scenario** · ListObjects allowed · GetObject allowed · Decrypt denied for key K2

1. Sort the audit events by request time and identify the acting role session. A user can assume more than one role.
2. Match the object’s encryption key ID to the denied key operation. The storage service may need a separate key authorisation.
3. Review the key policy and the role policy for that exact operation. Broad bucket access cannot resolve an independent key denial.

**How to verify** · K2 is the relevant resource here. If the key ID differs, check whether the log belongs to a different object version or another request.

[Back to Easy rooms](../README.md)
