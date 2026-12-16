# Race Conditions

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

timing-dependent file access races in SUID programs. Explains race conditions that occur when application behavior depends on the timing of concurrent requests. It practices identifying timing-sensitive flaws and understanding their impact.


## Tools and how to use them

SSH terminal, C source files, gcc, shell scripts, supplied room VM.

## Room workflow

1. Connect to the room VM with the provided credentials (`race` / `car` if still shown by the room) and read the instructions/source before running anything.\n2. Inspect the three challenge directories under `/home/walk`, `/home/run`, and `/home/sprint`; identify the vulnerable SUID program and the relevant check/use sequence.\n3. Read each C source file and understand the intended file/permission check before compiling or running the challenge.\n4. Follow the room task for each race: create the required file/symlink condition, run the provided program or loop, and observe when the check/use timing can be changed.\n5. Retrieve only the task's authorized proof/flag and note which race condition succeeded.\n6. Explain mitigations such as atomic operations, safe file descriptors, privilege dropping, and avoiding check-then-use path patterns.

## Notes to keep

Record the task, the exact command/request, the result, and the evidence that supports your answer. Use only the assigned room assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Race%20Conditions%22)
