# Nmap Post Port Scans

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

service/version detection, OS guessing, NSE scripts, and scan output. Covers the steps after port discovery, including service/version detection, OS detection, Nmap scripting, and saving scan results.


## Tools and how to use them

Nmap on the room AttackBox and assigned host.

## Room workflow

1. Start with a port scan and record the open ports. Limit follow-up probes to those ports when possible.\n2. Run `nmap -sV -p <PORTS> <TARGET_IP>` to fingerprint services, then compare version guesses with banners.\n3. Use `-O` only when the task asks for OS detection and the host is reachable enough for fingerprinting.\n4. Use default NSE scripts with `-sC` or the specific safe script named by the room; read script output and its limitations.\n5. Save results with `-oN` or the format requested and answer from the service/script evidence.\n6. Keep scans on the assigned target and avoid intrusive scripts unless the lab explicitly requires them.

## Notes to keep

Record the task, the exact command/request, the result, and the evidence that supports your answer. Use only the assigned room assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Nmap%20Post%20Port%20Scans%22)
