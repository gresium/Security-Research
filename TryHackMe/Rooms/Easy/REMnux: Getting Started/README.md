# REMnux: Getting Started

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

safe malware triage in the REMnux analysis environment. Introduces the REMnux toolkit and its role in malware analysis. It familiarizes learners with a Linux-based environment and tools used to inspect suspicious files.


## Tools and how to use them

REMnux tools such as file, hashes, strings, YARA, oledump, Wireshark, INetSim as tasked.

## Room workflow

1. Work only with the room's supplied sample in the isolated REMnux environment. Do not run unknown files on your host.\n2. Identify the file with `file <sample>` and calculate a hash with `sha256sum <sample>`; compare against any room reference.\n3. Extract static clues with `strings` or the specific tool introduced in the task.\n4. Use YARA or oledump only for the relevant rule/Office-file task; preserve command output and identify the matched artifact.\n5. For network-behavior exercises, use the room's isolated INetSim/network setup and inspect traffic with Wireshark.\n6. Summarize evidence and keep dynamic analysis isolated; do not connect malware to the public internet.

## Notes to keep

Record each task number, the command/action, and the evidence behind your answer. Use only the files, accounts, and infrastructure supplied by the room.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22REMnux%3A%20Getting%20Started%22)
