# Nmap Basic Port Scans

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Did the TCP handshake complete?**

## Evidence review

1. In the saved trace find the opening SYN and record both ports. Follow the same stream rather than counting neighbouring packets from other clients.
2. Check the sender of SYN-ACK, any final ACK and any reset. Mark the point at which the trace ends. Listener availability, established connection and completed application request are three distinct milestones.

## Handshake evidence in a saved capture

> **Illustrative evidence** · A report shows open but the trace ends with a reset.

1. In the supplied trace expand the TCP flags of the opening packet. Note both endpoint ports so a nearby connection cannot be mistaken for this one.
2. Follow the same stream to the SYN-ACK and identify the sender of the final reset. The order determines what the service had already acknowledged.
3. Look for a normal ACK completing the handshake before counting established sessions. A SYN-ACK alone does not show application use.

**Interpretation** — A client reset after SYN-ACK is consistent with an accepting listener. A server reset in direct response to the SYN tells a different story.

## Assessment

> **Potential impact** · A partial handshake can be misreported as a successful application session.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Record transport and application outcomes as separate log fields. |

## Retest

Compare a reset after SYN-ACK with a full connection carrying application data. Only the latter supports a claim about application activity.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

**Estimated time:** 60 minutes

## Overview

This room moves from host discovery to port enumeration. It explains what TCP and UDP ports represent, then compares TCP connect, TCP SYN, and UDP scans. It also covers choosing a port range and adjusting scan order and rate.

## Tools and environment

- **Nmap** from the TryHackMe AttackBox or another environment connected to the room network.
- **Wireshark**, when you want to inspect the handshake and reset packets shown in the lesson.
- Start the lab target and use its assigned IP wherever the room says `MACHINE_IP`. The room notes that the machine and AttackBox can take about one to two minutes to initialize.

## Task-by-task workflow

### 1. Introduction

Review the Nmap sequence: identify targets, discover live hosts, resolve names when applicable, and then scan ports. The focus here is port state and scan behavior rather than exploiting services.

### 2. TCP and UDP ports

Keep the transport protocol in mind when reading results: TCP and UDP have separate port spaces. Nmap reports a state based on the response or lack of response; a silent UDP port is not automatically confirmed open.

### 3. TCP connect scan

Run the room’s connect scan:

```bash
nmap -sT MACHINE_IP
```

A connect scan completes the TCP three-way handshake against a listening port, then closes the connection. The room’s packet example shows a SYN, SYN/ACK, ACK sequence followed by a reset. A closed port typically answers the initial SYN with RST/ACK. If running without elevated privileges, this is the available TCP scan type.

### 4. TCP SYN scan

Where the AttackBox privileges allow it, compare with:

```bash
sudo nmap -sS MACHINE_IP
```

A SYN scan does not finish the handshake: after a SYN/ACK indicates a listening service, Nmap sends a reset. Compare the open ports with the `-sT` result and note the different packet sequence.

### 5. UDP scan

Use the assigned target and the UDP scan requested by the task:

```bash
sudo nmap -sU MACHINE_IP
```

UDP has no handshake. A UDP service may respond to a probe; a closed UDP port may return ICMP port-unreachable; no response can leave the result as `open|filtered`. Use the room’s task output to distinguish confirmed evidence from uncertainty.

### 6. UDP scan options and port selection

Choose only the range needed for the exercise. Examples covered by the room include:

```bash
nmap -p- MACHINE_IP
nmap -p1-1023 MACHINE_IP
nmap -F MACHINE_IP
nmap -r MACHINE_IP
```

- `-p-` scans all ports; `-p1-1023` limits the range.
- `-F` scans the 100 most common ports.
- `-r` scans ports in numerical order instead of Nmap’s usual ordering.
- Timing templates `-T0` through `-T5`, rate limits, and parallelism affect speed and reliability. Faster settings can lose accuracy on a constrained target.

Use the exact options requested by the question rather than combining every option into one scan.

### 7. Summary and answer checks

For each answer, retain the command, target IP, port/protocol, reported state, and the response that supports the interpretation. Do not treat `open|filtered` as proof that a UDP service is listening.

## Room scope

Run scans only against the TryHackMe target assigned to this room. Do not reuse scan commands against systems outside the authorized lab.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
