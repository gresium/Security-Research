# Day 16 — Footprints in the Snow

**Room:** Log analysis and SSH brute-force investigation  
**Status:** Completed

---

## Goal

I investigated an SSH password-guessing attempt against the compromised server. I needed to distinguish three things from the evidence:

1. Which usernames the attacker tried.
2. Which of those usernames belonged to a real account.
3. The time of the first successful login.

Those answers come from the authentication records. Hydra shows the password attempt that succeeds; the server's authentication log shows what the server accepted and when.

## 1. Connect to the compromised server

The room gave me the SSH connection details and the password for the supplied `analyst` account. I connected from the AttackBox:

```bash
ssh analyst@10.113.146.141
```

I entered the room-provided password when prompted. Once I had a shell, I checked which account I was using and its numeric user and group IDs:

```bash
id
```

I initially typed `uid`, but that is not the command for this check. The shell returned “command not found”; `id` is the correct command.

## 2. Find the supplied password list

My first Hydra command referred to `wordlist.txt` as if it were in the current directory. Hydra stopped with:

```text
[ERROR] File for passwords not found: wordlist.txt
```

I searched the machine for the file instead of guessing its location:

```bash
find / -type f -name "wordlist.txt" 2>/dev/null
```

The search returned:

```text
/usr/local/share/setoolkit/src/fasttrack/wordlist.txt
```

The path matters because Hydra needs to be able to open the list. I used that full path in the next command.

## 3. Run Hydra against the room target

The room's target address was `10.113.146.141`. I ran Hydra for the `it-backup` account using the located list and four parallel tasks:

```bash
hydra -l it-backup -P /usr/local/share/setoolkit/src/fasttrack/wordlist.txt -t 4 ssh://10.113.146.141
```

What each option means:

- `-l it-backup` tests this one username.
- `-P .../wordlist.txt` supplies the password list.
- `-t 4` runs four attempts in parallel.
- `ssh://...` tells Hydra which service and target to use.

Hydra showed progress and an estimate of the remaining attempts. That progress line alone was not proof of a cracked password. I waited for the run to finish and treated a reported valid login as the result to verify against the server's authentication log.

## 4. Read the authentication evidence

To answer the room questions, I used the SSH authentication records on the compromised host. On this Linux machine, I checked the available authentication log:

```bash
sudo grep -E "Failed password|Accepted password|Invalid user" /var/log/auth.log
```

If the room's system writes authentication messages to the system journal instead, I can query the SSH service there:

```bash
sudo journalctl -u ssh --no-pager
```

I read the entries in time order and paid attention to the message type:

- `Invalid user NAME` means the attempted username was not recognized.
- `Failed password for NAME` records a rejected password guess. Repeated lines reveal usernames the attacker tried.
- `Accepted password for NAME` records a successful SSH login. Its timestamp is the evidence for the first confirmed success.

A failed attempt alone does not prove that an account exists. To check a candidate account directly on the host, I used:

```bash
getent passwd NAME
```

A returned account entry means the system knows that account; no output means it was not found in the account sources queried. I compared this with the authentication messages instead of assuming every username in the attack was real.

## 5. Work out each answer from the records

### Usernames targeted

I collected the distinct names attached to the failed or invalid-user SSH attempts. I removed duplicates because the same username can appear many times, then sorted the names alphabetically as the question requested.

### Account that exists

I checked which targeted name was a real local account using `getent passwd NAME` and corroborated it with the successful authentication record. This is why the “targeted usernames” answer can include names that do not exist, while the valid-account answer is only the account the system recognizes.

### First password crack time

I found the earliest `Accepted password` record in the attack sequence and copied its timestamp. I formatted it exactly as `YYYY-MM-DD HH:MM:SS`, as requested by the room. I used the timestamp in the log, not Hydra's progress estimate or the time I happened to run the command.

## Evidence and limits

The screenshots I have show the initial missing-wordlist error, the search result for the wordlist, and Hydra running against the target with four tasks. They do not show the completed Hydra success line or the relevant authentication-log entries. I have therefore documented the method and the evidence needed to derive the answers, but I have not inserted usernames or a timestamp that are not visible in my captured evidence.

## What I learned

The useful result was not simply that Hydra made many attempts. I had to trace the sequence from password-list location, to the controlled SSH test, to the server's own authentication records. The server log is what lets me separate guessed usernames from a real account and identify the first successful login.

---

<div align="center">

**Author / Gresa Hisa**

</div>
