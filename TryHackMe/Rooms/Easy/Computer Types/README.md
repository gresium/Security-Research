# Computer Types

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

## Selecting a device for a sensor

**Practice scenario** · A battery-powered sensor samples once per minute and sends a few bytes.

A microcontroller can sleep between samples. A general-purpose computer adds features and power costs that may be unnecessary.

**How to verify** · Calculate 1,440 samples per day. At 16 bytes each the raw daily buffer is 23,040 bytes before metadata.

[Back to Easy rooms](../README.md)
