# CAPA: The Basics

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

static capability analysis of Windows executables. Introduces CAPA for identifying capabilities in executable files. It explains how analysts use static indicators to understand what a suspicious program may do.


## Tools and how to use them

CAPA CLI, provided sample executable, REMnux/FlareVM as supplied.

## Room workflow

1. Use the sample file provided by TryHackMe; do not execute it. Record its filename and hash if the task asks.\n2. Run CAPA against the sample using the room's command (commonly `capa <file>`).\n3. Read the report by capability namespace (anti-analysis, communication, persistence, collection, or execution) and follow the rule/source references.\n4. Use the task's filter or output format to locate the requested capability and corroborate it in CAPA's evidence.\n5. Treat a capability match as evidence of code behavior, not proof that it executed.\n6. Record the match, related function/rule, and confidence/limitations.

## Notes to keep

Record each task number, the command/action, and the evidence behind your answer. Use only the files, accounts, and infrastructure supplied by the room.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22CAPA%3A%20The%20Basics%22)
