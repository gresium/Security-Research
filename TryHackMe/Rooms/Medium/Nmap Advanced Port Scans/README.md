# Nmap Advanced Port Scans

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

Advanced Nmap scan behavior and the packet-level meaning of TCP flags. You compare scan types, learn how firewalls affect results, and practise choosing options for the question being asked.

## Tools

- **Nmap** on the TryHackMe AttackBox.
- **Wireshark or tcpdump** when the task asks you to inspect the probes.
- **Room target only:** scanning techniques here can be noisy; stay within the assigned lab scope.

## Step-by-step workflow

1. Start the target and note its IP. Begin with a baseline scan and save output: `nmap -oN baseline.txt <TARGET_IP>`.
2. Use the task's requested scan type and flags; compare the result with the baseline. Common patterns include SYN scan `-sS`, connect scan `-sT`, UDP scan `-sU`, and ACK scan `-sA`.
3. For stealth/flag behavior lessons, use the specific scan flags the task names (for example FIN `-sF`, NULL `-sN`, or Xmas `-sX`) and record which ports Nmap calls open|filtered, closed, or filtered.
4. Control the port set explicitly with `-p <PORTS>`; use `-p-` only when the task requests a full TCP range. Add `-Pn` only when host discovery is blocked and the room directs you to skip it.
5. Compare responses against expected TCP behavior: SYN/ACK suggests listening, RST suggests closed, and silence or ICMP filtering can leave the state ambiguous. OS/firewall behavior may alter these interpretations.
6. Use `-sV` and `-sC` only after finding relevant open ports if the task asks for service enumeration.
7. Record the scan command, target, options, observed states, and how each result answers the question.

Do not use these scans on public hosts; execute them only on the room machine.

## Reference

[TryHackMe: Nmap Advanced Port Scans](https://tryhackme.com/room/nmapadvportscan)