# Virtualisation and Containers

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What survives container replacement?**

## Evidence review

1. Read the deployment definition. Draw the starting image, writable layer and mounted storage separately. Label every path the application changes.
2. Compare the container IDs before and after the recorded rollout. An unchanged service name can hide a completely new writable layer.

## What survives a restart?

> **Illustrative evidence** · Container A has /tmp/report and /data/report. Only /data is mounted.

1. Draw an outline around the container and place the writable layer inside. Draw the mounted volume outside and link it to /data.
2. Mark the two file paths on the diagram. Restarting the same container keeps its writable layer, so both can still be present.
3. Replace A on paper with B from the same original image. Attach the same volume and check which storage object each path now uses.

**Interpretation** — Only /data/report is expected to persist if neither file was in the image. If both survive, check for another mount or startup code that recreates them.

## Assessment

> **Potential impact** · Business records can disappear on ordinary deployment even if restarting the old instance appeared safe.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Declare the correct persistent volume and include it in the restore process. |

## Retest

Compare disposable markers after restart, replacement and backup restoration. Document which backing store retained each one.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room compares virtual machines and containers, showing how each packages and isolates workloads. It introduces hypervisors, guest operating systems, images, containers, and the operational trade-offs behind each approach.

## Walkthrough
1. **Model a virtual machine.** A hypervisor allocates virtual CPU, memory, storage, and network devices to a guest OS. Each VM typically carries its own kernel and operating system.
2. **Model a container.** A container packages an application and its dependencies while sharing the host kernel. Namespaces and control groups help isolate processes and resources.
3. **Compare isolation and overhead.** VMs generally provide a stronger boundary through hardware virtualization but use more resources. Containers start quickly and are lightweight, but share the kernel and depend heavily on correct host configuration.
4. **Distinguish image and runtime.** An image is a template; a container is a running instance. Changes inside a running container may not persist unless stored in a volume or committed through a controlled build.
5. **Review network and storage.** Identify how each environment receives addresses, exposes ports, and mounts persistent data. An exposed container port can make an internal service reachable.
6. **Apply to security.** Use trusted, patched images, minimize privileges, avoid unnecessary host mounts, and isolate workloads. Do not treat a container as a complete VM boundary.

## Notes
For each room example, record the host, guest/container, kernel boundary, data persistence method, and network exposure. These details determine the practical impact of a compromise.

## Inspect boundaries in the room
For a VM, identify hypervisor, guest OS, virtual NIC, and disk image. For a container, identify image, running container, host kernel, mapped port, and mounted volume. Ask what persists after the container stops and what access a container process has to the host. A published port creates a path from host/network to the container; a bind mount may expose host files. Record these details for each scenario because the isolation boundary and failure impact differ between VM and container.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
