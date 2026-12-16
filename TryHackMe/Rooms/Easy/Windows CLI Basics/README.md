# Windows CLI Basics

**Difficulty:** Easy  
**Platform:** TryHackMe

## Room overview

Introduces command-line interaction on Windows and the commands used to inspect files and system state. It builds the foundation for later Windows administration and security tasks.

## What the room teaches

Introduces command-line interaction on Windows and the commands used to inspect files and system state. It builds the foundation for later Windows administration and security tasks.


## Tools and how to use them

Windows Command Prompt or PowerShell in the room.

## Room workflow

1. Open the command interface specified by the room and identify whether it is CMD or PowerShell.\n2. Navigate with `cd`, list files with `dir` (CMD) or `Get-ChildItem` (PowerShell), and inspect text with `type`/`Get-Content`.\n3. Query identity with `whoami` and system details with `systeminfo` or the task's PowerShell cmdlet.\n4. Search the specified directory or file using `findstr` in CMD or `Select-String` in PowerShell.\n5. Use built-in help (`command /?` or `Get-Help`) to confirm syntax.\n6. Record the command and output that supports each task answer; keep the two shells' syntax distinct.

## Notes to keep

- Record each task number, the exact command or interface action, and the evidence that supports your answer.
- Replace example placeholders with the values provided by this room; do not test systems outside the lab.

## Reference

[Find the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Windows%20CLI%20Basics%22)
