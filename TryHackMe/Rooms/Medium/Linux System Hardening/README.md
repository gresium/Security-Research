# Linux System Hardening

## Room objective
This completed defensive room reviews practical configuration choices for reducing Linux attack surface: accounts and authentication, privilege boundaries, exposed services, file permissions, updates, firewalling, and auditability.

## Baseline and hardening workflow
1. **Inventory the host.** Record distribution/version, user and group list, listening services, package/update status, firewall state, and relevant log configuration using the room's commands.
2. **Secure identities.** Remove or disable unnecessary accounts, enforce strong authentication, restrict SSH access, and review sudoers for broad or passwordless privilege. Check configuration with the room's validation method before applying changes.
3. **Reduce exposure.** Identify services that are not business-required and disable them in the lab. Restrict management access to approved networks and use secure protocols.
4. **Review permissions.** Check ownership and mode on sensitive files and directories. Ensure secrets and configuration files are readable only by required users; do not apply broad recursive permission changes.
5. **Patch and monitor.** Apply the room's update process, verify package versions, enable relevant logs, and ensure logs are protected and retained.
6. **Verify after each change.** Re-check the service, account, permission, or firewall state and note any operational effect.

## Deliverable
For each finding, record the starting configuration, risk, exact hardening action, verification command/output, and rollback consideration. Hardening is a balance of reducing exposure while keeping required services available.

## Why the SSH setting appears unchanged

**Practice scenario** · A configuration file has been edited but the effective SSH policy still differs.

Included files, conditional Match blocks or an unsuccessful reload can explain the discrepancy.

**How to verify** · Review effective settings for the intended account and validate configuration syntax before reload. Keep a recovery session available until a separate login succeeds.

[Back to Medium rooms](../README.md)
