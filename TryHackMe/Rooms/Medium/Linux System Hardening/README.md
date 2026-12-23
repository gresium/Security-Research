# Linux System Hardening

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why is the effective Linux policy different from the edited file?**

## Evidence review

1. Compare the file under change control with the running service’s configuration source. Include conditional sections and included files. A setting can apply only to a particular user or connection.
2. Review syntax validation and reload records together. A failed reload can leave the previous policy active even though the file now looks correct. Keep recovery access available during approved changes.

## Why the SSH setting appears unchanged

> **Illustrative evidence** · A configuration file has been edited but the effective SSH policy still differs.

1. Compare the edited configuration file with the effective policy report. Check whether the daemon uses an alternate file or conditional settings for the account.
2. Read the configuration validation result and the most recent reload event. A rejected reload may leave the previous configuration active.
3. Use the approved change procedure and retain recovery access while verifying a fresh authorised session. An existing connection may predate the change.

**Interpretation** — If only one account differs, review the matching conditional block. If every account differs, check the loaded configuration and reload status first.

## Assessment

> **Potential impact** · An unverified hardening change can leave unintended access active or lock out authorised administration.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Manage the effective policy centrally, validate before reload and document recovery procedures. |

## Retest

Compare fresh authorised sessions for relevant account classes after a successful reload. Existing sessions do not prove the new policy is active.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
