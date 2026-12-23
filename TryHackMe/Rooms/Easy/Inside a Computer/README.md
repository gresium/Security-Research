# Inside a Computer

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which component causes the slowdown?**

## Evidence review

1. Open Task Manager → Performance and record CPU, available memory and disk activity during equal idle and busy intervals. Keep the workload fixed.
2. Open Resource Monitor. Compare hard faults with disk response time and the process doing I/O. File-backed reads can cause faults without a hardware defect.

## Why more storage may leave a machine slow

> **Illustrative evidence** · Available RAM 180 MB · disk activity 98% · free storage 90 GB

1. Open Task Manager → Performance → Memory during the slowdown. Note available memory and committed memory at the same time.
2. Open Resource Monitor → Memory. Compare hard faults per second with disk activity. A hard fault means a page had to be retrieved from storage.
3. Close one unused memory-heavy program and repeat the same task. Compare response time and paging activity under the new workload.

**Interpretation** — If both improve, memory pressure is plausible. If disk activity stays high, inspect the Disk tab for another workload before recommending hardware.

## Assessment

> **Potential impact** · An incorrect diagnosis may lead to replacing storage while memory pressure persists.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Size memory for measured demand and investigate storage separately when latency remains high. |

## Retest

Compare median completion times over several identical runs before and after one controlled change.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
