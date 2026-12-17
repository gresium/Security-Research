# Linux Privilege Escalation

**Difficulty:** Medium
**Platform:** TryHackMe
**Official room:** Linux Privilege Escalation

## Overview

The room provides an intentionally misconfigured Debian host for practicing Linux privilege escalation. Work methodically from host and account enumeration to the specific weakness demonstrated in each task. Verify that a candidate is usable by the current account before attempting it.

## Tools

- SSH and a shell on the assigned Debian machine.
- Linux built-in tools such as `id`, `sudo`, `find`, `ps`, and file-permission utilities.
- LinPEAS only if the room or your own enumeration plan calls for it; review automated findings manually.

## Workflow

1. **Connect and establish context:** use only the room credentials. Record `whoami`, `id`, `hostname`, `uname -a`, and the current directory.
2. **Inspect privileges:** run `sudo -l` as permitted and review group membership, readable files, writable paths, scheduled tasks, services, and SUID/capability findings.
3. **Validate each lead:** note the file owner, mode, version, and whether the current user can influence the relevant executable, script, or configuration. A suspicious item alone is not an escalation path.
4. **Follow the task’s technique:** the room presents techniques as separate exercises. Use its provided hints and commands, changing only what is necessary in the disposable VM.
5. **Verify the result:** confirm the effective identity with `id` or `whoami` and collect the requested flag/evidence.
6. **Explain prevention:** apply least privilege, correct file ownership and permissions, restrict sudo rules, patch vulnerable software, and secure scheduled jobs/services.

## Notes

Keep a record of the exact enumeration command, finding, proof of exploitability, and remediation. Avoid persistence or changes unrelated to the challenge.

## Practical analysis workflow

Run the room's enumeration steps first and record the exposed services and versions. For each candidate weakness, connect the observed service to the room's stated vulnerability, verify prerequisites, and keep the exploit directed at the assigned machine. Capture the proof of initial access separately from proof of elevated access; they answer different questions.

Use the minimum commands needed to establish impact. Record the account context, relevant process or file evidence, and the cleanup or reset state. In a defensive summary, include the root cause, the vulnerable configuration, patch or mitigation, and a way to validate the fix without repeating the exploit.
