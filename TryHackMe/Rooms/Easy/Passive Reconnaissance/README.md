# Passive Reconnaissance

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Passive Reconnaissance](https://tryhackme.com/room/passiverecon)

## What you learn

The room gathers information from public records and third-party services without directly probing the target. It covers WHOIS, DNS, search engines, social media, and public internet data, and asks you to reason about how each source can support an investigation.

## Tools

- Browser and search engines
- WHOIS / RDAP lookup
- `nslookup` or `dig`
- Public search and internet-record services referenced by the room

## Room workflow

1. Start with the organization or domain supplied by the room. Keep a source URL and the exact query for each finding.
2. Use WHOIS/RDAP to inspect registration data; note that privacy services or redaction can hide contact details.
3. Use `nslookup` or `dig` for the requested DNS records (A, MX, NS, TXT, or other types). Interpret the record in context; DNS output alone does not establish that a service is vulnerable.
4. Use search engines and the room's named public-data sources to find indexed pages, employee/public profile details, and exposed organizational information.
5. Follow the task's questions about how the gathered information could help an attacker, while distinguishing confirmed facts from assumptions.
6. Do not connect to, scan, or test the discovered systems. Direct interaction is active reconnaissance and outside this room's passive scope.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/passiverecon)
- [ICANN Lookup](https://lookup.icann.org/en)