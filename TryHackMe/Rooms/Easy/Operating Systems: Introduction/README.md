# Operating Systems: Introduction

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