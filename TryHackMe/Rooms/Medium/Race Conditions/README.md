# Race Conditions Challenge

**Difficulty:** Medium  
**Platform:** TryHackMe  
**Room:** [Race Conditions Challenge](https://tryhackme.com/room/raceconditions)

## What you learn

This hands-on Linux challenge contains three independent vulnerable SUID programs in the `walk`, `run`, and `sprint` home directories. Each program has source code and a protected flag. The objective is to understand the check/use timing flaw in each program and retrieve the corresponding flag inside the authorized VM.

## Tools

- TryHackMe lab VM
- SSH client
- Linux shell, `ls`, `cat`, and file-permission inspection
- The supplied C source and vulnerable binaries
- Compiler or scripting tools only if the challenge instructions require them

## Room workflow

1. Start the VM, allow several minutes for it to initialize, then connect with the room credentials: username `race`, password `car`.
2. Inspect `/home/walk`, `/home/run`, and `/home/sprint`. For each challenge, compare the source file, binary permissions, and protected flag permissions before attempting the race.
3. Begin with Walk as recommended by the room. Trace the program's file check and subsequent file use; identify the interval in which a path or file can change.
4. Follow the challenge's prescribed method to trigger the timing window. Keep the attempt confined to the challenge binary and its files; avoid modifying unrelated system paths.
5. Repeat the source-to-behavior analysis separately for Run and Sprint. They are independent challenges, so a successful method for one should not be assumed to work for the others.
6. Read each flag only after the corresponding challenge binary grants the intended access. Record which directory produced each answer.

## Defensive lesson

Avoid check-then-use operations on attacker-controlled paths. Use safe file-descriptor based operations, atomic primitives, and appropriate privilege reduction so path changes cannot redirect a privileged program between validation and use.

## Sources

- [Official TryHackMe challenge](https://tryhackme.com/room/raceconditions)
- [OWASP: Race Conditions](https://owasp.org/www-community/pages/vulnerabilities/race_conditions)