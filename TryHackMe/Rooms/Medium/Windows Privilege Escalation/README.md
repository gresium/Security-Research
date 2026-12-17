# Windows Privilege Escalation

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

## Practical analysis workflow

Run the room's enumeration steps first and record the exposed services and versions. For each candidate weakness, connect the observed service to the room's stated vulnerability, verify prerequisites, and keep the exploit directed at the assigned machine. Capture the proof of initial access separately from proof of elevated access; they answer different questions.

Use the minimum commands needed to establish impact. Record the account context, relevant process or file evidence, and the cleanup or reset state. In a defensive summary, include the root cause, the vulnerable configuration, patch or mitigation, and a way to validate the fix without repeating the exploit.
