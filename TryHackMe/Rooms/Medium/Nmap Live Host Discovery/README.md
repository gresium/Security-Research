# Nmap Live Host Discovery

**Difficulty:** Medium  
**Platform:** TryHackMe  
**Room:** [Nmap Live Host Discovery](https://tryhackme.com/room/nmap01)

## What you learn

This room covers target enumeration and live-host discovery with Nmap. You compare ARP, ICMP, TCP, and UDP probes, learn what different scan options send, and see how privilege level and network filtering affect results.

## Tools

- Nmap in the TryHackMe AttackBox
- The room's browser network simulator
- The deployed lab network with Windows and Ubuntu hosts

## Room workflow

1. Start the browser simulator for the early tasks. Use `nmap -sL -n <range>` to list target addresses without sending discovery probes; practise calculating CIDR and range expansion.
2. Start the room network and AttackBox for the practical tasks. Wait for the hosts to initialize and use only the subnet shown in the room.
3. Run the instructed discovery commands, including `nmap -sn <target>` where appropriate. Compare local-link ARP discovery with routed ICMP and TCP/UDP probes.
4. Inspect the command options and scan output rather than assuming a default scan uses one probe type. Privileged and unprivileged Nmap may use different TCP discovery behavior.
5. Try the task's instructed ICMP echo, timestamp/address-mask, TCP SYN/ACK, and UDP discovery examples. Note which response indicates a live host and which may be blocked or filtered.
6. Complete the questions using the exact subnet, range, and output in the task. A host that does not answer a particular probe is not necessarily offline.

## Evidence to record

Keep the scan command, target scope, and relevant output together. Do not scan public or unrelated networks for this room.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/nmap01)
- [TryHackMe Nmap module](https://tryhackme.com/module/nmap)