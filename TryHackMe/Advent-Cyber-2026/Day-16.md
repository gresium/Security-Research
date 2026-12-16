# Day 16 — Footprints in the Snow

**Room:** Log analysis and SSH brute-force investigation  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I used authentication evidence to understand an SSH brute-force attempt: which usernames were targeted, which account existed, and when the first successful password was found.

## Attack simulation

The lab used Hydra against the authorized target and a supplied password list. I first located the list because the terminal's current directory did not contain the file:

```bash
find / -type f -name "wordlist.txt" 2>/dev/null
```

Then I passed the returned full path to Hydra and limited parallel SSH attempts as the room recommended:

```bash
hydra -l <username> -P /path/to/wordlist.txt -t 4 ssh://<TARGET_IP>
```

Hydra reported its progress and estimated remaining time. The SSH service was rate-limiting attempts, so the run took several minutes. The important output was the successful match, not simply the number of attempts.

## Log review

I used the authentication log to separate failed guesses from successful authentication. Repeated failures show which names the attacker tried; the first `Accepted password` entry identifies the account and timestamp where the password was cracked.

I kept two questions separate: a username can be targeted without existing, and a successful login is stronger evidence than a failed attempt. The answer about the crack time must come from the timestamp on the first successful authentication record, in the format requested by the room.

## What I took away

Brute-force activity is a sequence, not one isolated failure. Reading the log chronologically helps distinguish attempted usernames, valid accounts, and the first confirmed successful login.

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
