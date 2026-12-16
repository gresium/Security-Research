# Linux CLI Basics

**Difficulty:** Easy  
**Platform:** TryHackMe

## Room overview

Introduces everyday Linux terminal commands for navigating files and directories and inspecting system information. It builds familiarity with the command line used in later security labs.

## What the room teaches

Introduces everyday Linux terminal commands for navigating files and directories and inspecting system information. It builds familiarity with the command line used in later security labs.


## Tools and how to use them

AttackBox terminal; pwd, ls, cd, cat, less, man, grep.

## Room workflow

1. Open the terminal and use `pwd` to identify the current directory; use `ls -la` to include hidden entries.\n2. Navigate with absolute and relative paths using `cd`; confirm each location with `pwd`.\n3. Inspect text with `cat` or `less`; use `head`/`tail` for selected portions.\n4. Search file contents with `grep -n '<text>' <file>` and locate files with `find <path> -name '<pattern>'`.\n5. Check command help using `man <command>` or `<command> --help`; identify options from the installed version.\n6. Use `whoami`, `id`, `uname -a`, and `ip a` only for the system information the tasks ask for. Record command and output for each answer.

## Notes to keep

- Record each task number, the exact command or interface action, and the evidence that supports your answer.
- Replace example placeholders with the values provided by this room; do not test systems outside the lab.

## Reference

[Find the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Linux%20CLI%20Basics%22)
