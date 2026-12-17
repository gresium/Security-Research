# Inside a Computer

## Room objective
This completed hardware introduction explains how the processor, memory, storage, motherboard, and peripherals work together when a computer runs software. It connects component roles to performance and basic troubleshooting.

## Walkthrough
1. **Follow power and startup.** The system firmware initializes hardware and hands control to a bootloader, which starts the operating system. Distinguish firmware from the OS and from applications.
2. **Trace instruction execution.** The CPU fetches and executes instructions. Cores can work in parallel; clock rate alone does not describe total performance.
3. **Distinguish memory and storage.** RAM is fast working memory that is generally volatile; SSD/HDD storage retains files when power is off. Applications and data are loaded from storage into memory as needed.
4. **Understand the motherboard and buses.** The board connects CPU, memory, storage, and peripherals. Data moves over interfaces with different speeds and purposes.
5. **Map peripherals.** Input devices provide data, output devices present results, and network adapters connect the system to other machines.
6. **Use the component model for troubleshooting.** A slow application may be CPU-bound, memory-constrained, storage-limited, or waiting on the network. Observe symptoms before replacing components.

## Security connection
Hardware supports the security controls above it: firmware updates, secure boot, encryption keys, and trusted execution features. Physical access can bypass many software assumptions, so device handling and disk encryption are part of a complete security posture.

## Trace a program from power-on
At startup, firmware initializes hardware and selects a boot device; the bootloader starts the OS kernel; the OS launches services and user applications. When an application opens a file, the OS checks permissions and reads data from storage into memory. The CPU executes instructions using registers/cache and RAM, while storage retains data after shutdown. Use this sequence to classify room examples: a corrupt file is a storage/filesystem issue, a process crash is runtime state, and a missing device can involve firmware, driver, or hardware. Security features such as Secure Boot and disk encryption protect different stages and should not be conflated.

## Why more storage may leave a machine slow

**Practice scenario** · A laptop has ample free disk space but pauses when switching applications.

Compare available RAM, paging activity and disk latency during the pause. Memory pressure can push active pages to disk.

**How to verify** · Close one memory-heavy application and repeat the same workload. Compare latency alongside paging activity.

[Back to Easy rooms](../README.md)
