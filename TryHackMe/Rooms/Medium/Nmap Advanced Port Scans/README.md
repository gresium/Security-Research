# Nmap Advanced Port Scans

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What can an ambiguous port state support?**

## Evidence review

1. Read the exact combined state and reason from the archived report. Preserve uncertainty when the tool cannot distinguish several explanations for the same observation.
2. Compare the saved traffic with host listener records and firewall outcomes for the same transport and time. Local presence of a listener does not imply network accessibility.

## Reading an ambiguous state

> **Illustrative evidence** · An archived report uses open or filtered for a port with no recorded response.

1. Read the exact state and reason from the archived report. Preserve the combined wording because the observation cannot distinguish both alternatives.
2. Compare the supplied packet timestamps with policy decisions from the same network segment. Establish whether any reply was visible to the recorder.
3. Check the contemporaneous host listener inventory. A locally bound application and a path that permits access are independent properties.

**Interpretation** — A local listener plus a firewall drop can explain both observations. Without time-matched records retain the uncertain state.

## Assessment

> **Potential impact** · Forcing an uncertain observation into open or closed can distort compliance reporting.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Keep local service state, policy decision and observed reachability in separate inventory fields. |

## Retest

Review an example with a listener behind a deny policy. The report should preserve both facts without inventing a successful connection.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

**Estimated time:** 60 minutes

## Overview

This room examines scan types that manipulate TCP flags or alter how probes reach a target. It covers NULL, FIN, Xmas, Maimon, ACK, Window, custom scans, spoofing and decoys, fragmentation, and idle scanning. These methods do not reliably bypass firewalls; their results depend on the target OS, network path, and filtering policy.

## Tools and environment

- **Nmap** on the TryHackMe AttackBox or a host connected to the lab.
- **Wireshark** or **tcpdump** for packet-level inspection when useful.
- Use only the room’s assigned machine and the exact parameters required by each task.

## Task-by-task workflow

### 1. Introduction

Establish the distinction between port discovery and the advanced probe behavior covered here. Keep a baseline scan result for comparison.

### 2. TCP NULL, FIN, and Xmas scans

Run the individual scan type specified by the task against the room target:

```bash
nmap -sN MACHINE_IP
nmap -sF MACHINE_IP
nmap -sX MACHINE_IP
```

These probes send, respectively, no TCP flags, FIN only, or the Xmas combination. On many TCP/IP implementations, a closed port responds with RST while an open port may remain silent; filtered and silent results can therefore appear as `open|filtered`. The behavior is not universal. Record the actual result rather than claiming that silence proves the port is open.

### 3. Maimon scan

Use the task’s Maimon scan and compare its TCP flags and output with the preceding scans:

```bash
nmap -sM MACHINE_IP
```

Interpret it as a probe experiment whose result depends on implementation and filtering, not as a guaranteed detection method.

### 4. ACK, Window, and custom scans

The ACK scan is useful for mapping filtering behavior; it does not directly distinguish open from closed ports:

```bash
nmap -sA MACHINE_IP
```

Where the room asks, compare with the Window scan (`-sW`) and a custom TCP flag scan (`--scanflags`). Note which ports appear filtered or unfiltered and which response led to that conclusion. Avoid interpreting “unfiltered” as “open.”

### 5. Spoofing and decoys

Follow the room’s controlled lab example for source-address spoofing (`-S`) or decoys (`-D`). These options change packet attribution and may require interface, routing, or privilege settings. A spoofed scan can fail to receive replies because they are routed to the spoofed address; use only the lab target and task values.

### 6. Fragmented packets

Use the fragmentation option only in the exercise that asks for it. Compare the resulting traffic and scan output with the baseline. Fragmentation can be reassembled or blocked by network devices and is not a general firewall bypass.

### 7. Idle (zombie) scan

An idle scan depends on a suitable third-party “zombie” host whose IP ID behavior can be observed. Use the room’s supplied zombie and target values with the task’s `-sI` syntax; do not substitute unrelated hosts. Record the zombie, target, and observed inference, and recognize that modern systems often make this technique unreliable.

### 8. Getting more details and summary

Use the room’s requested verbosity or packet-trace options to explain what Nmap sent and how the target replied. For every result, capture the command, scan type, target, port state, and packet evidence.

## Interpretation reminders

- TCP response patterns vary across operating systems and middleboxes.
- `open|filtered` is ambiguous; it does not confirm a listening service.
- An ACK scan’s “unfiltered” result says the probe was not blocked, not that the port is open.
- Keep all advanced probes inside the assigned TryHackMe lab.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
