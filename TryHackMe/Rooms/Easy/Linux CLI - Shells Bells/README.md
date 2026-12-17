# Linux CLI - Shells Bells

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Official room:** [Linux CLI - Shells Bells](https://tryhackme.com/room/linuxcli-aoc2025-o1fpqkvxti)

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

**Practice scenario** · A handover mentions a hidden note. The ordinary directory listing looks empty.

Compare `pwd` and `ls -la` in the exercise directory. Leading dots affect listing visibility while permissions govern access.

**How to verify** · Distinguish a missing file from a file you can list but cannot read. Keep the exact error and current directory together.

[Back to Easy rooms](../README.md)
