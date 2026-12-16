# FlareVM: Arsenal of Tools

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

Windows malware-analysis and reverse-engineering tools. Introduces FlareVM as a Windows environment for malware analysis and reverse engineering. It surveys the included tools and how analysts use them in a controlled lab.


## Tools and how to use them

FlareVM Windows VM; PEStudio, FLOSS, capa, Ghidra, x64dbg, Wireshark as the task specifies.

## Room workflow

1. Use the isolated FlareVM supplied by the room and copy the provided sample into its analysis workspace. Never execute it on your host.\n2. Begin with static triage: calculate a hash, inspect file type/metadata, and use PEStudio or FLOSS for indicators/strings as the task directs.\n3. Use capa to identify behaviors, then map its rule evidence to the question; use Ghidra for static code review or x64dbg only when a dynamic task explicitly requires it.\n4. If network behavior is examined, keep it in the lab's controlled setup and inspect PCAPs in Wireshark.\n5. Record tool version, sample hash, finding, and evidence location. Treat a tool result as a lead that needs corroboration.

## Notes to keep

Record each task number, the exact command/action, and supporting evidence. For OSINT, keep source links and corroboration. Use only the room's supplied assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22FlareVM%3A%20Arsenal%20of%20Tools%22)
