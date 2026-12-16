# Nmap Live Host Discovery

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

host discovery methods and how filtering affects reachability results. Covers discovering active hosts with Nmap using ARP, ICMP, and TCP/UDP probes. It explains how network position and filtering affect discovery results.


## Tools and how to use them

Nmap on the AttackBox; supplied subnet/target range.

## Room workflow

1. Confirm the target network range is explicitly within the room scope.\n2. Use the instructed discovery scan, commonly `nmap -sn <CIDR>`, and note which probes are used from the task.\n3. Compare ARP discovery on a local segment with ICMP/TCP probes routed across networks.\n4. If a host does not respond, do not conclude it is offline; consider blocked ICMP and use the room's specified TCP/UDP discovery probes.\n5. Validate discovered hosts with the task's follow-up scan and record IP/MAC/hostname evidence.\n6. Do not probe ranges outside the TryHackMe lab.

## Notes to keep

Record the task, the exact command/request, the result, and the evidence that supports your answer. Use only the assigned room assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Nmap%20Live%20Host%20Discovery%22)
