# Microsoft Windows Hardening

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why did a Windows hardening setting revert?**

## Evidence review

1. Record the setting’s exact scope, computer or user, the time of change and the local value. Compare the local console with the effective policy report.
2. After scheduled refresh read the winning policy source. If the change depends on startup, compare again after the managed restart. A policy assignment alone does not prove enforcement.

## Why a local hardening change reverts

> **Illustrative evidence** · A workstation setting looks correct until the next policy refresh.

1. Record the local value and time immediately after the change. Read the applied computer policy separately from the user policy.
2. After the next scheduled refresh compare the effective setting and the winning policy source. A higher-priority policy can restore the previous value.
3. Review the centrally approved configuration and verify any correction on a pilot device through another refresh cycle.

**Interpretation** — A value that survives a refresh is stronger evidence than a screenshot taken immediately after editing. If it changes only after restart, review startup configuration.

## Assessment

> **Potential impact** · An apparent local fix can disappear during routine policy refresh, leaving workstations inconsistent.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Correct the controlling policy and roll it out to a monitored pilot group. |

## Retest

Verify the effective setting through refresh and restart. Confirm ordinary business applications still operate.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room summary

This completed Windows 10 lab covers workstation hardening across identity and access management, network management, application management, storage, and updates. It demonstrates configuration choices that reduce common routes to compromise.

## Environment

The room provides a Windows 10 test machine. Use the room console or Remote Desktop as instructed. The lab credentials are provided in the room; do not copy them into public notes.

## Walkthrough

### 1. Baseline the workstation

Before changing settings, identify the Windows version, current user, enabled protections, network profile, installed applications, and update state. Record the starting configuration so that each later change can be verified.

### 2. Identity and access management

Review local users and group membership. Identify accounts with administrative rights and remove unnecessary privilege in the lab. Check User Account Control and authentication configuration. Apply least privilege: everyday work should not require an administrator token.

### 3. Network management

Inspect the active network profile, firewall status, and enabled services. Confirm that inbound access is restricted to what the workstation needs. Avoid disabling the firewall as a troubleshooting shortcut; determine which rule or service is responsible for a required connection.

### 4. Application management

Review installed software and startup behavior. Remove or disable applications that are not needed, and use built-in protection settings to reduce unsafe execution. Verify that security updates are enabled for applications as well as Windows itself.

### 5. Storage management

Review storage and encryption controls. The room discusses BitLocker and related protections; check whether data-at-rest protection is enabled and understand how recovery keys must be managed. Apply permissions to sensitive directories according to user role.

### 6. Update Windows and verify

Check Windows Update status, install or confirm the room's required updates, and verify the resulting state. Use the room's hardening checklist to summarize the settings. For each change, document its security purpose and any operational consequence.

## Hardening checklist

- Standard users for routine tasks; tightly controlled administrator accounts.
- Firewall enabled with narrow rules and unneeded services disabled.
- Applications and Windows kept current.
- Sensitive data protected with appropriate disk encryption and access permissions.
- Security configuration checked regularly and documented.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
