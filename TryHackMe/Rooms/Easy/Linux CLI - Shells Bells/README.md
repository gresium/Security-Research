# Linux CLI - Shells Bells

**Difficulty:** Easy  
**Platform:** TryHackMe

## Room overview

Introduces Linux command-line navigation through a seasonal investigation. It practices listing files, moving through directories, reading hidden files, searching logs, and locating suspicious files.

## What the room teaches

Introduces Linux command-line navigation through a seasonal investigation. It practices listing files, moving through directories, reading hidden files, searching logs, and locating suspicious files.


## Tools and how to use them

AttackBox terminal, pwd, ls, cd, cat, grep, find.

## Room workflow

1. Start the room terminal and establish location with `pwd`; list visible and hidden files using `ls -la`.\n2. Follow the task path one directory at a time with `cd`, checking `pwd` after each move.\n3. Read the hidden guide or clue using `cat <file>`; quote only the relevant clue in notes.\n4. Inspect the requested log under `/var/log`; use `grep 'Failed password' <log>` to find matching authentication events when instructed.\n5. Search the specified home directory with `find /home/socmas -type f` and inspect candidate files with `file` and `cat`.\n6. Answer each question from the file/log output and note the exact command that produced the evidence.

## Notes to keep

- Record each task number, the exact command or interface action, and the evidence that supports your answer.
- Replace example placeholders with the values provided by this room; do not test systems outside the lab.

## Reference

[Find the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Linux%20CLI%20-%20Shells%20Bells%22)
