# Active Directory Basics

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

AD domains, users/groups, domain controllers, and authentication. Introduces Active Directory concepts such as domains, users, groups, and authentication. It explains how directory services organize Windows environments and why they are important in security assessments.


## Tools and how to use them

room Windows domain environment, ADUC/PowerShell tools as provided.

## Room workflow

1. Read the domain diagram and identify the domain, domain controller, organizational units, users, and groups.\n2. Connect to the room environment using the provided account and confirm domain context with `whoami` and `echo %USERDOMAIN%` (CMD) or `$env:USERDOMAIN` (PowerShell).\n3. Inspect the directory objects requested by the tasks using the provided GUI or PowerShell commands such as `Get-ADUser`/`Get-ADGroup` if the module is available.\n4. Trace group membership to determine effective access; distinguish authentication (Kerberos/NTLM) from authorization via ACLs/groups.\n5. Answer from the directory object or event evidence and record the command/path used.\n6. Use only the room domain; do not change accounts or directory policy unless specifically instructed.

## Notes to keep

Record each task, the exact command/action, result, and evidence. Keep investigations and testing within the TryHackMe environment.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Active%20Directory%20Basics%22)
