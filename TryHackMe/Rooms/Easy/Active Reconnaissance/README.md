# Active Reconnaissance

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

authorized direct probing and service discovery. Introduces direct interaction with a target to discover hosts and services. It covers basic network discovery methods and explains how active probing differs from passive research.


## Tools and how to use them

Nmap, ping, browser, curl, room target.

## Room workflow

1. Start the supplied target and note its IP/domain and allowed scope.\n2. Test the room host with the instructed reachability method; remember ICMP may be filtered.\n3. Run the task's Nmap host/port discovery command against that lab IP only.\n4. For a discovered service, inspect its banner or page with the specified client (browser, curl, or Nmap version detection).\n5. Record command, target, result, and what the observation means; validate before drawing conclusions.\n6. Stop at the room scope and avoid scanning public domains or neighboring addresses.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Active%20Reconnaissance%22)
