# Operating Systems: Introduction

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does printing continue after the editor closes?**

## Evidence review

1. Draw the saved document, editor, spooler service and device as four separate objects. A file has a different lifetime from the process that opened it.
2. Inspect the existing queue and compare job owner with service status. Submission to the spooler establishes a handoff. It does not prove paper reached the output tray.

## Why closing a window may leave work running

> **Illustrative evidence** · An editor is open, a print job waits and the spooler is running

1. Locate the editor in Task Manager and record its PID. A process is a running instance, while the saved document is data.
2. Open the print queue and note the job owner and state. A queued job can remain pending independently of the editor window.
3. Compare the spooler service state with the queue status. A running service can still be waiting for a printer to become available.

**Interpretation** — A pending job does not prove the editor is frozen. An offline device and a stopped spooler require different fixes.

## Assessment

> **Potential impact** · A delayed document may be printed after the owner leaves a shared device.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use authenticated release and expiry for unclaimed jobs. |

## Retest

Hold a harmless job in a test queue, verify owner release and check expiry of an unclaimed copy.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces an operating system as the layer that coordinates hardware and software. It covers operating-system families, users, processes, memory, storage, filesystems, and the ways people interact with a computer.

## Walkthrough
1. **Identify the OS role.** An operating system allocates CPU time and memory, controls devices, provides filesystems, and enforces users and permissions. Connect each room example to one of these responsibilities.
2. **Compare OS families.** Review desktop, server, mobile, and embedded systems and compare Windows, Linux, macOS, Android, and other examples by their typical role—not just by appearance.
3. **Understand processes.** A running program becomes a process with an identity, memory, and permissions. Distinguish a program on disk from an executing process and consider why process ownership matters.
4. **Explore users and access.** Identify how accounts separate activity and how permissions limit access to files and services. Administrative/root accounts can alter system-wide state and should be used sparingly.
5. **Relate storage and filesystems.** A filesystem organizes persistent files and metadata; memory holds data while programs run. Explain how a file path maps to a location in the OS.
6. **Compare interaction models.** A graphical interface supports visual navigation; a command-line interface supports precise, scriptable actions. Both ultimately request OS services.

## Security connection
The OS is a critical security boundary. Updates, least privilege, secure configuration, logging, and backups protect its components and data. When investigating a host, first identify the OS and context because commands, paths, and security controls vary.

## Apply the concepts to a host
For a running application, trace the chain: executable stored on disk → OS loads code/data into memory → CPU executes instructions → OS mediates file, device, and network access. A process has a user/security context, so the same program can have different permissions under different accounts. When asked about a filesystem, identify whether the path is on persistent storage or a temporary location. When asked about memory, distinguish it from disk storage. These distinctions explain why restarting a system clears some state but does not remove files, and why a low-privilege process cannot automatically read protected files.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
