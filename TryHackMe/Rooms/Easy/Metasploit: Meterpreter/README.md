# Metasploit: Meterpreter

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

Meterpreter session interaction and post-exploitation concepts. Introduces Meterpreter sessions and common post-exploitation capabilities in a controlled environment. It focuses on understanding session interaction and the evidence these actions may leave.


## Tools and how to use them

msfconsole, Meterpreter session on the lab target.

## Room workflow

1. Complete the room's authorized initial access step and list sessions with `sessions -l`.\n2. Interact with the session ID provided by the lab using `sessions -i <ID>` and confirm the target context with `sysinfo` and `getuid`.\n3. Use the specific Meterpreter commands the tasks request; inspect help with `help`.\n4. Distinguish Meterpreter commands from commands executed in the target shell; use `shell` only when required.\n5. Capture requested evidence and avoid persistence, credential collection, or actions not explicitly required by the lab.\n6. Close the session and document the capability and defensive evidence it could leave.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Metasploit%3A%20Meterpreter%22)
