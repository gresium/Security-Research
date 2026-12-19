# Windows Privilege Escalation

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which permissions matter for a Windows service installation?**

## Evidence review

1. Read the service’s configured account and application path from the managed configuration. Separate executable files, approved update locations and writable runtime data.
2. Inspect the effective access report for each directory. Identify the group responsible for inherited Modify rights. Distinguish normal service startup needs from installation and update needs.

## A service account and a writable folder

> **Illustrative evidence** · A Windows service runs under a privileged identity while its application folder grants Modify to ordinary users.

1. Read the service’s Log On identity and documented installation path from the managed inventory. Keep the executable and runtime data directories separate.
2. Open the recorded effective permissions report for the folder. Identify which group supplies Modify and whether the rule is inherited.
3. Compare the rights required for normal startup with those required for software updates. An update account may need permissions ordinary users do not.

**Interpretation** — Constrain modification of application files while preserving required data writes. Confirm both service startup and the approved update process in a pilot.

## Assessment

> **Potential impact** · Broad change rights on files trusted by a privileged service can undermine the service boundary.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Restrict software changes to the authorised update process. Grant the running service only necessary data access. |

## Retest

Validate normal startup, a managed update and an ordinary user’s effective access in a pilot. The first two must work without ordinary software modification rights.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room teaches a disciplined Windows enumeration workflow for finding misconfigurations that can elevate a low-privileged account. The objective is to prove the relevant privilege boundary in the lab and explain the underlying configuration weakness.

## Tools
Room-provided Windows VM and low-privileged account, PowerShell/CMD, Windows service/task tools, and any enumeration utilities explicitly supplied by the room.

## Walkthrough

### 1. Establish the current context
Run `whoami`, `whoami /groups`, `whoami /priv`, `hostname`, and `systeminfo`. Record user, groups, token privileges, OS build, and architecture before searching for escalation paths.

### 2. Enumerate common surfaces
Inspect services and their executable paths/permissions; scheduled tasks; installed software; writable directories in PATH; registry/service configuration; and accessible credentials. Use the room's recommended enumeration tool if provided, but verify promising findings manually.

### 3. Validate a candidate
For a service or task, determine who runs it, whether the current user can modify its binary/configuration, and when it executes. For a privilege token, confirm that it is enabled and usable in this context. A suspicious permission alone is not a successful escalation.

### 4. Follow the room's chosen path
Use only the specific technique taught by the task. Make the minimal change, trigger the service/task only as directed, and verify the new identity or integrity level with `whoami`.

### 5. Document the root cause
Record pre-escalation identity, misconfiguration evidence, action, post-escalation identity, and remediation. Remove test changes if the room expects cleanup.

## Defensive controls
Patch Windows, restrict service/task modification rights, remove stored credentials, use least privilege, and audit privileged token assignment.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
