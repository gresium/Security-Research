# Windows Command Line

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How do you identify one Windows process unambiguously?**

## Evidence review

1. Open Notepad normally. In Command Prompt read `tasklist` and copy its PID and session. Compare the row against Task Manager before continuing.
2. Use `tasklist /FI "PID eq 1234" /V` with the observed number. Close the test window normally and refresh. A background process can survive a window closing.

## Sorting task output

> **Illustrative evidence** · A search for app returns several lines in a process listing.

1. Run `tasklist` in Command Prompt and locate the Image Name, PID and Session columns. A text match anywhere in a row can include unrelated processes.
2. With Notepad open, run `tasklist /FI "IMAGENAME eq notepad.exe"`. The filter asks Windows for an exact executable name rather than matching a substring.
3. Run `tasklist /FI "IMAGENAME eq notepad.exe" /FO CSV` to compare the same rows in a structured format. Keep each PID paired with its session.

**Interpretation** — Multiple PIDs indicate separate processes. A single process may host several tabs, so a window count can differ.

## Assessment

> **Potential impact** · An image name alone can identify several users’ processes and lead to disruption of the wrong session.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Include host, PID, start time and session in support tickets. |

## Retest

Two entries sharing an image name must remain distinguishable. Recheck identity after a process restart.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room teaches practical use of Windows Command Prompt (`cmd.exe`) to inspect a remote Windows VM. Tasks cover system details, network configuration, filesystem navigation, processes, and basic power commands.

## Connection and task flow
1. **Connect to the room machine** using the supplied method and credentials. On first SSH connection, verify the target address and accept the host key only for the lab machine. Do not reuse lab credentials elsewhere.
2. **System information:** run `ver` and `systeminfo`; use the hostname, OS version, and hardware fields requested by the task. Long output can be paged with `more`.
3. **Network troubleshooting:** run `ipconfig /all`, `ping`, `tracert`, and `nslookup` as appropriate. Interpret each command correctly: DNS resolution, route discovery, and ICMP reachability test different things.
4. **Filesystem operations:** use `cd`, `dir`, `tree`, `mkdir`, `type`, `copy`, `move`, and `del`. Use `/?` for parameters and verify the working directory before changing or deleting files.
5. **Processes:** `tasklist` lists running processes; `tasklist /FI "imagename eq notepad.exe"` filters by image. A PID can be passed to `taskkill` for the task requested by the exercise.
6. **Power actions:** review the room's restart, shutdown, and abort options; understand the effect before running them on a connected machine.

## Notes
Keep the full command syntax where quotes or switches matter. Treat output as host-specific evidence, and remember that a remote VM may suppress ping or differ from a local Windows installation.

## Task evidence and common pitfalls
When connecting remotely, distinguish the SSH client on the AttackBox from the Windows command prompt on the target; the shell prompt tells you which host will receive a command. Use `systeminfo` or `ver` for OS questions, not the AttackBox's local version. For network questions, preserve the exact interface and DNS server from `ipconfig /all`. A filtered port or blocked ICMP echo can explain a failed ping even when the host is active. Use `tasklist /FI` exactly with quotes around the filter, and distinguish a process image name from a PID. Before a restart/shutdown command, check the task wording: it may interrupt the room machine.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
