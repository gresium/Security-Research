# Day 7 — Scan-ta Clause

**Room:** Scan-ta Clause  
**Focus:** Network discovery  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I scanned the authorized room host across all TCP ports and asked Nmap to identify services and display banners:

```bash
nmap -sV -p- <MACHINE_IP> --script=banner
```

The results showed a web service, FTP on port 21212, and a custom TCP service on port 25251. I opened the website to read its banner, connected to FTP as `anonymous`, listed the files, and retrieved the first key fragment. I then connected to the custom service with Netcat and used its help output to discover the key command.

For the third fragment, I checked UDP services and queried the room's DNS TXT record. I joined the three fragments in order to unlock the dashboard. From its terminal, `ss -tulnp` showed the database listener. I connected to the named database, listed its tables, and selected the flag row.

## Answers and findings

- - Website message: `Pwned by HopSec`
- - FTP key fragment: `3aster_`
- - App key fragment: `15_th3_`
- - DNS key fragment: `n3w_xm45`
- - MySQL port: `3306`
- - Database flag: `THM{4ll_s3rvice5_d1sc0vered}`

## What I learned

Network discovery is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
