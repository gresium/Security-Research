# The Lay of the Land

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

basic Windows host and network enumeration. Introduces basic system and network enumeration from an attacker's perspective. It practices collecting useful information before deciding what to investigate next.


## Tools and how to use them

Windows VM, Command Prompt/PowerShell, built-in system utilities.

## Room workflow

1. Connect to the room's Windows host using its supplied access details.\n2. Establish identity and privileges with `whoami` and `whoami /priv`; inspect OS/hostname with `systeminfo` or the task's command.\n3. Enumerate network configuration with `ipconfig /all`, routes with `route print`, and connections with `netstat -ano` as asked.\n4. Inspect users/groups and running processes using the task's built-in utilities; note service names, paths, and account context.\n5. Gather findings first; do not modify settings or attempt escalation unless a later task explicitly asks.\n6. Keep a table of command, output, and the security-relevant fact it reveals.

## Notes to keep

Record each task number, the exact command/action, and supporting evidence. For OSINT, keep source links and corroboration. Use only the room's supplied assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22The%20Lay%20of%20the%20Land%22)
