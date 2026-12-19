# Computer Types

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Will the sensor keep every measurement during an outage?**

## Evidence review

1. Write down sample rate, record size and the longest expected disconnection. Convert the interval and outage into the same unit before dividing.
2. Include timestamps and integrity fields. Compare the total with usable persistent storage separately from RAM. An application restart can remove an in-memory queue.

## Selecting a device for a sensor

> **Illustrative evidence** · 16 bytes per sample · one sample every 30 seconds · 24 hours offline

1. Convert one day into seconds with 24 × 60 × 60. Use the same unit as the sample interval before dividing.
2. Divide 86,400 by 30 and multiply the sample count by 16. This gives payload bytes before timestamps or framing.
3. Add a four-byte timestamp to every record and recompute. Compare against 64 KiB using 1,024 bytes per KiB.

**Interpretation** — 2,880 samples require 57,600 bytes with timestamps. A 65,536-byte buffer leaves 7,936 bytes for overhead. Check whether the device also stores other data there. Compare this requirement with usable device memory before selecting the controller.

## Assessment

> **Potential impact** · Buffer exhaustion or power loss can hide precisely the interval monitoring was needed.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use durable storage sized for realistic overhead and document what happens at capacity. |

## Retest

Replay sequential dummy readings across the planned outage and compare missing or duplicate sequence numbers after recovery.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room surveys personal computers, workstations, servers, mobile devices, embedded systems, and other computing platforms. It explains how intended use, capacity, and environment shape the system's hardware and security needs.

## Walkthrough
1. **Classify by role.** Identify whether the device is designed for one user, many simultaneous users, a specialized task, or an embedded control function.
2. **Compare constraints.** Workstations prioritize interactive performance; servers prioritize availability and concurrent services; mobile devices balance performance, battery, and portability; embedded devices may have limited interfaces and long maintenance lifetimes.
3. **Map hardware to workload.** Consider CPU, memory, storage, network interfaces, and accelerators. Explain which component limits the room's example workload.
4. **Connect role to operating system.** The OS and management model often reflect the device's purpose. A server may run without a desktop interface; an embedded device may expose a narrow control surface.
5. **Assess security implications.** Identify data handled, network exposure, physical access, update availability, and the device's role in a larger system. A small embedded device can still be a critical network entry point.
6. **Apply the concepts to scenarios.** For each example, justify the computer type using its function and constraints rather than relying on form factor alone.

## Takeaway
Device category helps anticipate its attack surface and operational needs, but it does not determine security by itself. Inventory, secure configuration, access control, patching, and lifecycle planning remain necessary across all types.

## Match computer role to controls
For each room scenario, state the device's primary function, data sensitivity, network exposure, and lifecycle. A server often has remote administration and many users; a workstation has interactive software and user data; an embedded device may have constrained updates and a long service life. Then choose controls that fit: restrict remote management, inventory firmware, segment specialized devices, and plan replacement where patches are unavailable. Form factor alone is not a security classification; a small IoT device may control a critical process, while a large server may contain only low-sensitivity data.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
