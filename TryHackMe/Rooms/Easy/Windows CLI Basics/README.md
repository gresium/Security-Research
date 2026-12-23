# Windows CLI Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which executable did the Windows command resolve to?**

## Evidence review

1. Open Command Prompt. Check `cd` and `echo %COMSPEC%` before interpreting output. PowerShell and cmd.exe can resolve the same text differently.
2. Compare `dir /a` in the exercise folder with `where.exe notepad.exe`. One describes directory contents while the other locates matching executable candidates. Use file properties to check publisher and version.

## A command resolves to the wrong file

> **Illustrative evidence** · Two installed copies of a program have the same filename

1. Open Command Prompt and run `where.exe notepad.exe`. Record the full paths. The executable name alone loses its location.
2. Run `echo %PATH%` and locate the matching directory. Compare the first result with the current directory shown by `cd`.
3. Use File Explorer Properties → Details to compare version and publisher information for the file you actually located.

**Interpretation** — The number of paths varies by Windows installation. If the variable prints literally, check whether the terminal opened PowerShell instead of cmd.exe.

## Assessment

> **Potential impact** · Two installations with the same filename can cause support staff to diagnose the wrong version.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use documented full paths for managed jobs and track approved versions. |

## Retest

Compare machines with different PATH ordering. Both should load the intended managed build.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces Windows command-line work for system discovery, network checks, file and directory operations, and process management. It focuses on Command Prompt and the commands used to answer practical questions about a Windows host.

## Core workflow
1. **Open the supplied command prompt** and confirm the prompt's current drive and directory. Use `cd` and `dir` to navigate and list files.
2. **Identify the host:** run `ver` for the Windows version and `systeminfo` for broader OS, hardware, and host details. Save long output to a file when the room requires careful review.
3. **Inspect networking:** use `ipconfig /all` for interface configuration, `ping` for basic reachability, `tracert` for route behavior, and `nslookup` for DNS resolution. A blocked ping does not prove the host is down.
4. **Manage files:** practice `mkdir`, `type`, `copy`, `move`, and `del` on lab files. Confirm the path before destructive actions.
5. **Inspect processes:** use `tasklist` and filter by image name, then use `taskkill` only on the process specified by the room. Understand PID versus process name.
6. **Use help and filters:** run `/?` on a command and use `more` to page through long output. Windows paths and quoting differ from Unix shells.

## Evidence
For each answer, record the exact command and relevant output line. Avoid pasting entire system dumps when a single field supports the conclusion. These commands are discovery aids, not a substitute for validating what a service or process is doing.

## Command examples and interpretation
Use `whoami` to identify the current account, `hostname` for the host, `ver` for the OS version, and `systeminfo` for detailed build information. `ipconfig /all` reports interface configuration; `nslookup NAME` tests DNS; `ping HOST` tests ICMP reachability but a failed response does not prove the host is offline. Use `dir /a` to include hidden items and `type FILE` for short text files. Filter processes with `tasklist /FI "imagename eq notepad.exe"`; confirm the PID before using `taskkill`. Commands are case-insensitive, but paths, quotes, and switches still matter.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
