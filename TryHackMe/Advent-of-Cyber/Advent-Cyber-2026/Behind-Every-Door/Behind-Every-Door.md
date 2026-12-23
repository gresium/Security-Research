# Day 08 — Behind Every Door

**Room:** Web directory brute-forcing  
**Status:** Completed

---

## Objective

I used Gobuster against the authorised Wareville Gazette target to discover paths that were not linked from its homepage, then inspected the room's exposed configuration and dashboard.

## 1. Run the directory scan

I used the target IP supplied by the lab and a wordlist of common path names:

```bash
gobuster dir -u http://<MACHINE_IP> \
  -w /usr/share/wordlists/dirb/common.txt -x env
```

Here, `-u` sets the target URL, `-w` points to the candidate wordlist, and `-x env` also tests names ending in `.env`. Gobuster requests each candidate path and reports responses that may indicate a resource exists.

## 2. Review the results

I reviewed the discovered paths rather than assuming every response was useful. A path not linked from a homepage can still be reached directly if the server permits it. The room's results led me to an exposed configuration file.

## 3. Follow the room's evidence

I inspected the exposed configuration and used the information provided by the lab to reach the Gazette staff dashboard. The security issue was that configuration information was being served from a location a visitor could request.

## What I learned

A hidden URL is not access control. Sensitive configuration should not be placed in a public web directory, and a scan result needs to be reviewed carefully before deciding what it means.

---

<div align="center">

**Author | Gresa Hisa**

</div>
