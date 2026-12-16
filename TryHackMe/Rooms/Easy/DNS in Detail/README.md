# DNS in Detail

**Difficulty:** Easy  
**Platform:** TryHackMe

## Room overview

Explains how domain names are resolved and how DNS records support internet services. It introduces common record types and the commands used to query DNS.

## What the room teaches

Explains how domain names are resolved and how DNS records support internet services. It introduces common record types and the commands used to query DNS.


## Tools and how to use them

dig, nslookup, DNS record diagrams.

## Room workflow

1. Use the room's domain in `dig <DOMAIN> A` or `nslookup <DOMAIN>` and identify the returned address.\n2. Query the record types used in the tasks: A/AAAA, CNAME, MX, TXT, NS, and PTR; distinguish what each record represents.\n3. Follow the resolver sequence in the diagrams: client stub, recursive resolver, authoritative server.\n4. For a reverse lookup task, query the supplied IP with `dig -x <IP>`.\n5. Compare TTL and authoritative answer fields when shown; do not treat cached results as proof of current ownership.\n6. Record the exact query, record type, and answer used for each task.

## Notes to keep

- Record each task number, the exact command or interface action, and the evidence that supports your answer.
- Replace example placeholders with the values provided by this room; do not test systems outside the lab.

## Reference

[Find the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22DNS%20in%20Detail%22)
