# Day 08 — Behind Every Door

**Room:** Web directory brute-forcing  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I enumerated the Wareville Gazette website to find paths that were not linked from its homepage, then followed the exposed configuration to the staff dashboard.

## Method

Directory brute-forcing checks a web server against a wordlist of likely paths. A path can be unlinked and still accessible if the server has not restricted it.

In the lab, Gobuster was used against the authorized target:

```bash
gobuster dir -u http://<MACHINE_IP> \
  -w /usr/share/wordlists/dirb/common.txt -x env
```

The wordlist supplied candidate directory and file names. The `-x env` option also checked for files with the `.env` extension. I reviewed the discovered paths, opened the exposed configuration file, and used the lab's provided information to reach the Gazette staff dashboard.

## What I took away

A hidden path is not access control. Exposed configuration files can disclose sensitive values, so secrets should not be placed in publicly served directories. On an authorized assessment, directory discovery should be followed by careful review of each result rather than blind use of whatever a scan finds.

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
