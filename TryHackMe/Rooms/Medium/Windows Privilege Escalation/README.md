# Windows Privilege Escalation

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

Windows host enumeration and privilege misconfiguration analysis. Teaches how to enumerate a Windows host for weaknesses that could allow privilege escalation. It covers common misconfigurations and ways defenders can harden systems.


## Tools and how to use them

RDP/SSH/WinRM as provided, PowerShell, Windows built-in tools.

## Room workflow

1. Connect to the room host with the supplied low-privileged account; run `whoami`, `whoami /priv`, `hostname`, and `systeminfo`.\n2. Enumerate groups, services, scheduled tasks, installed software, writable paths, and stored configuration using the commands/tools the task names.\n3. Inspect service permissions and executable paths before attempting any change; determine whether the current user can modify a privileged component.\n4. Follow only the escalation technique the room task describes, then verify the new token/user context with `whoami`.\n5. Capture the requested proof and avoid persistence or unrelated system changes.\n6. Document the root cause and remediation: patch, least privilege, secure service ACLs, and remove exposed credentials.

## Notes to keep

Record each task, exact command/request, result, and evidence. Use only the room's assigned environment and stop after collecting the requested proof.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Windows%20Privilege%20Escalation%22)
