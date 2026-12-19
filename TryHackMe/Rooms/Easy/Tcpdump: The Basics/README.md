# Tcpdump: The Basics

[Easy rooms](../) · [TryHackMe room](https://tryhackme.com/room/tcpdump) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Is the evidence missing from the packet or just the display?**

## Evidence review

1. Read an offline file with `tcpdump -nn -tttt -r sample.pcap -c 5`. The options preserve numeric endpoints, show dates and cap the preview. Substitute the actual capture filename.
2. Compare a selected packet’s original and captured sizes in the frame metadata. Check whether many packets stop at the same size. Repeated cutoffs support a capture-length limit.

**Estimated time:** 60 minutes

## Overview

The room teaches how to capture packets, save them to a PCAP, write capture filters, and control how packets are displayed in the terminal. Tcpdump uses the libpcap library for packet capture.

## Tools and environment

- **Tcpdump** in the TryHackMe lab terminal.
- Use the AttackBox or the terminal provided in the active lab.
- Use only the room’s interface and target. Live capture commonly requires elevated privileges.

## Task-by-task workflow

### 1. Introduction

Start the lab machine and open its terminal. Confirm the tool and interface names before capturing. The room assumes basic familiarity with TCP/IP and recommends the networking rooms as preparation.

### 2. Basic packet capture

List interfaces, then capture on the interface specified by the task:

```bash
sudo tcpdump -D
sudo tcpdump -i <INTERFACE> -nn
```

Use `-nn` to keep addresses and ports numeric. Stop a live capture with Ctrl+C. Save packets rather than printing them when the task requires a PCAP:

```bash
sudo tcpdump -i <INTERFACE> -nn -w capture.pcap
tcpdump -nn -r capture.pcap
```

### 3. Filtering expressions

Tcpdump uses BPF capture-filter syntax. Filter by host, source/destination, port, or protocol, for example:

```bash
sudo tcpdump -i <INTERFACE> -nn host <IP>
sudo tcpdump -i <INTERFACE> -nn src host <IP>
sudo tcpdump -i <INTERFACE> -nn port 53
sudo tcpdump -i <INTERFACE> -nn tcp
```

Use the exact filter expressions requested in the exercise and compare the filtered count or packets with the unfiltered capture.

### 4. Advanced filtering

Combine expressions with parentheses and Boolean operators where the task asks. For example, a capture filter can select TCP traffic to or from one host and a chosen port:

```bash
sudo tcpdump -i <INTERFACE> -nn 'host <IP> and tcp port <PORT>'
```

Quote expressions so the shell passes the full filter to tcpdump. Keep BPF syntax distinct from Wireshark display filters.

### 5. Displaying packets

Read a saved capture and adjust output detail only as needed:

```bash
tcpdump -nn -r capture.pcap
tcpdump -nn -vv -r capture.pcap
tcpdump -nn -A -r capture.pcap
tcpdump -nn -X -r capture.pcap
```

Verbose modes show more decoded fields. ASCII or hex payload display can expose application data in an authorized capture; use it only when required by the question and treat captured credentials as sensitive.

### 6. Conclusion and evidence log

For each answer, record the command, interface or file, filter expression, and packet evidence. This makes it clear whether a result came from live traffic or a saved PCAP.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/tcpdump)
- [Tcpdump manual](https://www.tcpdump.org/manpages/tcpdump.1.html)

## Checking a truncated packet

> **Illustrative evidence** · A saved capture reports 1,514 bytes on the wire and 96 bytes captured.

1. Read the saved capture with `tcpdump -nn -r sample.pcap -c 5`. Numeric output preserves the actual addresses and ports without local name substitutions.
2. Select the same frame in Wireshark. Expand Frame and compare frame length with capture length. These describe different boundaries.
3. Subtract 96 from 1,514. The difference is the number of bytes unavailable from this recorded frame.

**Interpretation** — 1,418 bytes were omitted. Increasing display verbosity cannot recover them. Check whether other frames stop at the same capture length.

## Assessment

> **Potential impact** · Truncated packets can hide application data and lead to unsupported claims about what was transmitted.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Document capture settings and retain the minimum authorised data needed for the investigation. |

## Retest

Compare a known test frame’s original and recorded lengths. Confirm sensitive payload collection stays within the approved scope.

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
