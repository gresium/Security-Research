# Linux CLI - Shells Bells

[Easy rooms](../) · [TryHackMe room](https://tryhackme.com/room/linuxcli-aoc2025-o1fpqkvxti) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How did the holiday wishlist change?**

## Evidence review

1. Use pwd and ls -la in the room directory. Identify hidden notes before reading the script as text. Mark the input filename, redirected output and final replacement as separate stages.
2. Trace the sorted list by hand. Removing duplicate rows can alter quantities. At each && mark what must succeed before the next command runs. Compare the possible final files with the saved copies.

## Room objective

Follow McSkidy's Linux CLI clues on the `tbfc-web01` server. You use basic navigation and file-reading commands, search authentication logs, find and inspect a suspicious shell script, and practise pipes, redirection, and privilege boundaries.

## Environment and tools

Use the split-view terminal and connection details supplied by the active room.

Tools used: Bash, `pwd`, `ls`, `cd`, `cat`, `grep`, `find`, `whoami`, and basic system utilities.

## Task workflow

1. **Start the lab and identify the shell.** In the room terminal, run:
   ```bash
   echo "Hello World!"
   pwd
   ls
   cat README.txt
   ```
   The README gives the next directory clue.
2. **Find the hidden guide.**
   ```bash
   cd Guides
   ls -la
   cat .guide.txt
   ```
   `ls -la` shows dotfiles that ordinary `ls` omits. The guide points to `/var/log` and a search for failed logins.
3. **Search the authentication log.**
   ```bash
   cd /var/log
   grep "Failed password" auth.log
   ```
   Read the username, source host, and timestamps in matching lines. The room story ties repeated failures against `socmas` to the HopSec source.
4. **Locate the suspicious script.**
   ```bash
   find /home/socmas -name '*egg*'
   ```
   Open the discovered `eggstrike.sh` with `cat`; do not execute it. Trace each line:
   - `cat wishlist.txt | sort | uniq` pipes the file through sorting and duplicate removal.
   - `> /tmp/dump.txt` writes/overwrites the output file.
   - `rm wishlist.txt && ...` runs the next command only if removal succeeds.
   - `mv eastmas.txt wishlist.txt` replaces the original wishlist with the staged file.
5. **Verify the impact.** The room directs you to view `http://MACHINE_IP:8080` in the lab browser and observe the changed wishlist.
6. **Practise the system commands and privilege boundary** asked for in the remaining task text. Use `whoami` to confirm the current user. The room demonstrates that reading `/etc/shadow` is denied to an ordinary user and that administrative access changes what files can be read. Do not modify the VM beyond the room instructions.

## What to record

For each answer, save the command and the output that proves it. In particular, distinguish the clue file, authentication-log evidence, script contents, and browser-visible impact.

## Source

[Official TryHackMe room](https://tryhackme.com/room/linuxcli-aoc2025-o1fpqkvxti)

## Missing entries in a holiday log

> **Illustrative evidence** · A holiday login report is missing entries. Three log rows contain Failed password. Two share the same source address.

1. Run `grep -n 'Failed password' auth.log` in the directory containing the exercise log. Line numbers let you return to the raw evidence.
2. Run `grep -c 'Failed password' auth.log`. This counts matching lines. Compare with the first listing to confirm one event per line.
3. Underline the address following from on each matching line. Count distinct addresses separately because one client can retry.

**Interpretation** — Three failures from two addresses answer different questions. If grep reports a missing file, compare pwd with the directory containing auth.log before changing the pattern.

## Assessment

> **Potential impact** · A successful script can still remove meaningful repeat requests.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Preserve the original and validate both total rows and unique entries before replacing a business file. |

## Retest

Use a scratch list with two apples and one pear. Confirm whether the intended output contains three requests or two distinct items.

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
