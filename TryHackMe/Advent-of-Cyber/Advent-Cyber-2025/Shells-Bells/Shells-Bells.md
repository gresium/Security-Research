# Day 1 — Shells Bells

**Room:** Shells Bells  
**Focus:** Linux CLI  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I started by checking where I was and listing the supplied files. Reading `README.txt` pointed me to a hidden guide in `Guides`. I used `ls -la` because a normal listing hides dotfiles, then opened `.guide.txt` with `cat`. This exposed the first flag.

For the investigation task, I searched the supplied authentication log for failed SSH passwords with `grep "Failed password" auth.log`. The entries pointed to the `socmas` account, so I searched that home directory for the suspicious Eggstrike script and read it before treating it as malicious:

```bash
find /home/socmas/ -name '*eggs*'
cat /home/socmas/2025/eggstrike.sh
```

To inspect root's command history, I switched users with `sudo su` and ran `history`. The history contained the final flag. I also checked McSkidy's Documents folder for the optional side-quest note.

## Answers and findings

- - Directory listing command: `ls`
- - Guide flag: `THM{learning-linux-cli}`
- - Log filtering command: `grep`
- - Eggstrike flag: `THM{sir-carrotbane-attacks}`
- - Switch to root: `sudo su`
- - Root history flag: `THM{until-we-meet-again}`

## What I learned

Linux CLI is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
