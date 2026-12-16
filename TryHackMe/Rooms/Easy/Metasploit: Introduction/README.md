# Metasploit: Introduction

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

Metasploit console, module selection, options, and controlled exploitation. Introduces the Metasploit Framework and its role in authorized security testing. It covers the framework's basic structure and how modules are selected and used in a lab.


## Tools and how to use them

msfconsole and the room's intentionally vulnerable target.

## Room workflow

1. Start `msfconsole` in the AttackBox and use `help` or `search <term>` to locate the module the task names.\n2. Read the module information and required options with `info` and `show options` before running it.\n3. Set only the room target values (`RHOSTS`, `RPORT`, and any required local callback setting) from the task instructions.\n4. Confirm the module and target are correct, then run the lab exercise with `check` if supported and `run`/`exploit` as instructed.\n5. Inspect the resulting session with `sessions -l` and interact only with the room target.\n6. Record module name, options, outcome, and evidence. Do not use modules against public or unapproved hosts.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Metasploit%3A%20Introduction%22)
