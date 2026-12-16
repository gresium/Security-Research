# Linux Privilege Escalation

**Difficulty:** Medium  
**Platform:** TryHackMe

## Room overview

Teaches how to assess a Linux host for misconfigurations that could allow a low-privileged user to gain elevated access. It covers enumeration and common escalation paths in a lab.

## Tools and how they are used

Linux shell enumeration (`id`, `sudo -l`, `find`, `getcap`, `uname -a`), plus the room's scripts such as LinPEAS when provided and reference material like GTFOBins.

## Suggested room workflow

Enumerate identity, sudo rights, SUID/capabilities, cron, writable files, and kernel context; validate one lead at a time and explain the misconfiguration that enables escalation.

## What to capture in the walkthrough

- Room objective and lab scope.
- Tools, commands, requests, filters, or configuration changes used.
- Evidence that supports each answer or finding.
- What the finding means and the relevant defensive lesson.
- Your own screenshots, notes, and flags from the completed lab (if you choose to include them).

## Research reference

[Search Google for the official TryHackMe room page and task details](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Linux%20Privilege%20Escalation%22)

## Personal walkthrough

*Add your exact steps and findings after we work through the room.*
