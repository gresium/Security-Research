# Nmap Basic Port Scans

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

TCP/UDP scan mechanics and port states. Explains common TCP and UDP port-scanning techniques with Nmap. It compares scan behavior and teaches how to interpret open, closed, and filtered port results.


## Tools and how to use them

Nmap on AttackBox; Wireshark for packet behavior if supplied.

## Room workflow

1. Start the target and record its IP. Run the basic scan command the task asks for and save results.\n2. Compare TCP connect (`-sT`) and SYN (`-sS`) scan behavior where the exercise asks; note required privileges.\n3. Run the specified UDP scan (`-sU`) on the room's listed ports and interpret open|open|filtered carefully.\n4. Use `-p <PORTS>` for the exact requested ports and `-p-` only if tasked with all TCP ports.\n5. Explain open, closed, and filtered from the response behavior and room output.\n6. Keep all probes on the assigned machine.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Nmap%20Basic%20Port%20Scans%22)
