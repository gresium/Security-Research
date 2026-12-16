# Subdomain Enumeration

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

enumerating in-scope subdomains. Covers methods for discovering subdomains associated with a target domain. It explains how subdomains expand the attack surface and how to validate findings safely.


## Tools and how to use them

DNS tools, certificate/search sources, Gobuster if the task uses it.

## Room workflow

1. Record the base domain and scope stated by the task.\n2. Use passive sources or the provided wordlist first; keep the source of each candidate.\n3. Where requested, run the room's DNS enumeration command against the lab domain, such as `gobuster dns -d <DOMAIN> -w <WORDLIST>`.\n4. Validate a candidate by resolving it with `dig <SUBDOMAIN> A` and by visiting it only if the room explicitly authorizes active validation.\n5. Distinguish a wildcard DNS response from a real discovered host by checking the baseline behavior.\n6. Report verified subdomains with the method and evidence.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Subdomain%20Enumeration%22)
