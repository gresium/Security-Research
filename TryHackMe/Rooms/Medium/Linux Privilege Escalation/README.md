# Linux Privilege Escalation

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

Linux host enumeration for misconfigurations and privilege boundaries. Teaches how to assess a Linux host for misconfigurations that could allow a low-privileged user to gain elevated access. It covers enumeration and common escalation paths in a lab.


## Tools and how to use them

SSH, shell commands, sudo, find, system/process tools; linPEAS only if tasked.

## Room workflow

1. Connect to the room with its supplied low-privileged account. Run `id`, `whoami`, `hostname`, and `uname -a` to establish context.\n2. Enumerate sudo rights with `sudo -l`, users/groups, SUID files, capabilities, writable paths, cron jobs, and running services using the task's commands.\n3. Check each finding against the room's evidence: version, permissions, ownership, and whether the current account can actually use it.\n4. Follow the relevant escalation path introduced by the task; keep proof and flags within the target.\n5. Avoid changing unrelated files or persistence.\n6. Explain the misconfiguration and remediation (least privilege, safe permissions, patched software, restricted sudo, and service hardening).

## Notes to keep

Record each task, exact command/request, result, and evidence. Use only the room's assigned environment and stop after collecting the requested proof.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Linux%20Privilege%20Escalation%22)
