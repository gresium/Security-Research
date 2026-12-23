# Day 04 — /home Alone

**Room:** Linux command line  
**Status:** Completed

---

## Objective

I used the Linux shell to navigate the host, inspect files, and learn how to gather basic information about the system and its running services.

## The command-line workflow

I treated each command as one small question about the machine:

- `pwd` — where am I right now?
- `ls` — what files and directories are here?
- `cd DIRECTORY` — how do I move into a directory?
- `cat FILE` — what does a readable text file contain?

I checked the working directory before relying on a relative path. If I could not find a file, I listed the current directory and navigated to the location that contained it instead of assuming it was in my home folder.

The room also introduced checking system information and running processes or services. Those checks help answer different questions: system information describes the host, while process and service listings show what is currently running. When a file or script was relevant, I inspected its contents to understand its purpose before acting on it.

## Why the small checks matter

A command can fail simply because I am in the wrong directory or using the wrong path. Confirming the current location, listing files, and reading a file before running it made the investigation easier to follow and reduced guesswork.

## What I learned

The shell is a way to inspect a system, not just a place to launch tools. Knowing where I am, what files are present, and what services are running gives me a reliable starting point for later Linux investigations.

---

<div align="center">

**Author | Gresa Hisa**

</div>
