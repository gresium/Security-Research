# Passive Reconnaissance

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

public-source information gathering without directly probing the target. Introduces information gathering from public sources without directly contacting the target. It covers tools and data sources such as WHOIS, DNS lookups, and public internet records.


## Tools and how to use them

browser, WHOIS/RDAP, DNS lookup tools, search engine.

## Room workflow

1. Use only the domain or organization supplied by the room. Begin with its official website and record public names, contact details, and linked domains.\n2. Query WHOIS/RDAP for registration data and note which fields are redacted or privacy-protected.\n3. Use `dig <DOMAIN> A`, `MX`, `NS`, or `TXT` as the task requests; interpret the record rather than assuming it proves active ownership.\n4. Review public certificate transparency or search results only when the room directs you to them; verify findings from more than one source.\n5. Keep a source URL and timestamp for each finding and distinguish confirmed evidence from inference.\n6. Do not scan or contact discovered hosts; that would be active reconnaissance.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Passive%20Reconnaissance%22)
