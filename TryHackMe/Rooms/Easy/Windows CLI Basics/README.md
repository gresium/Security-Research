# Windows CLI Basics

## Room objective
This completed room introduces Windows command-line work for system discovery, network checks, file and directory operations, and process management. It focuses on Command Prompt and the commands used to answer practical questions about a Windows host.

## Core workflow
1. **Open the supplied command prompt** and confirm the prompt's current drive and directory. Use `cd` and `dir` to navigate and list files.
2. **Identify the host:** run `ver` for the Windows version and `systeminfo` for broader OS, hardware, and host details. Save long output to a file when the room requires careful review.
3. **Inspect networking:** use `ipconfig /all` for interface configuration, `ping` for basic reachability, `tracert` for route behavior, and `nslookup` for DNS resolution. A blocked ping does not prove the host is down.
4. **Manage files:** practice `mkdir`, `type`, `copy`, `move`, and `del) on lab files. Confirm the path before destructive actions.
5. **Inspect processes:** use `tasklist` and filter by image name, then use `taskkill` only on the process specified by the room. Understand PID versus process name.
6. **Use help and filters:** run `/?` on a command and use `more` to page through long output. Windows paths and quoting differ from Unix shells.

## Evidence
For each answer, record the exact command and relevant output line. Avoid pasting entire system dumps when a single field supports the conclusion. These commands are discovery aids, not a substitute for validating what a service or process is doing.