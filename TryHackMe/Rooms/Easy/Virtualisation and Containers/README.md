# Virtualisation and Containers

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

## What survives a restart?

**Practice scenario** · A file survives a container restart but disappears when the container is replaced.

Restarting reuses the writable layer. A replacement normally starts with a fresh layer from the image.

**How to verify** · Compare container IDs and mount destinations across both events. Identify which data belongs in a persistent volume.

[Back to Easy rooms](../README.md)
