# IronShade

| | |
|---|---|
| **Platform** | TryHackMe |
| **Room** | [IronShade](https://tryhackme.com/room/ironshade) |
| **Difficulty** | Medium |
| **Category** | Linux forensics, compromise assessment |
| **Target** | `10.82.176.37` (hostname `cybertees`) |
| **Tools** | Linux terminal: `grep`, `ps`, `crontab`, `find`, `systemctl` |
| **Status** | Completed, 01.01.2027 |

---

## How I solved it, in short

1. In the user list, I found an account with a typo in its name: `mircoservice`.
2. I searched for that name everywhere else on the system.
3. It led me to a cronjob, two running programs and two services, all started from the attacker's home folder.
4. In `/`, I found another hidden file with a typo in its name: `.systmd`.
5. The SSH log showed me which IP address had tried to log in to the account.
6. The installed packages contained a malicious one, with a secret code in its description.

**The key:** one wrong letter. Once I had the name `mircoservice`, almost every other answer came from searching for it.

---

## The case

The hacking group IronShade attacks Linux servers. This server was compromised, and the task was to find out what the attacker left behind.

---

## Step by step

### Step 1: Identify the machine

Every Linux system has its own ID. It makes clear which machine the findings belong to.

```bash
cat /etc/machine-id
```

> **Machine ID:** `dc7c8ac5c09a4bbfaf3d09d399f10d96`

### Step 2: Find the backdoor account

**What I looked for:** an account that should not exist. Most accounts on Linux belong to services and cannot log in. So I listed only the ones with a login shell:

```bash
grep -E "sh$" /etc/passwd
```

```
root          UID 0
ubuntu        UID 1000
mircoservice  UID 1001
```

`root` and `ubuntu` are normal. The third one is not, for two reasons:

- **The name has a typo.** It looks like `microservice`, but the `r` comes before the `c`. I read over it myself and first entered the correct spelling, which was wrong. That is exactly how the trick works.
- **It pretends to be a service, but is a normal user.** Service accounts usually have a UID below 1000 and no login shell.

> **Backdoor account:** `mircoservice`

### Step 3: Find out how the attacker comes back

**What I looked for:** something that starts the malware again after a restart. This is called persistence. A common place is the crontab of root:

```bash
sudo crontab -l | grep -v "^#"
```

`grep -v "^#"` hides the comment lines, so only the real jobs are left.

Some of the jobs only start the remote desktop of the lab. This one starts a program from the attacker's folder:

```
@reboot /home/mircoservice/printer_app
```

`@reboot` means that it runs every time the machine starts.

> **Cronjob:** `@reboot /home/mircoservice/printer_app`

### Step 4: Check what is running right now

```bash
ps aux | grep "[m]ircoservice"
```

The brackets around the `m` stop `grep` from finding itself, so the count is correct.

| User | PID | Program |
|---|---|---|
| root | 570 | `/home/mircoservice/.tmp/.strokes` |
| root | 845 | `/home/mircoservice/printer_app` |

- `.strokes` starts with a dot, and so does its folder `.tmp`. In Linux, the dot hides a file from a normal `ls`.
- Both programs run as **root**, so they have full control over the system. Searching only for processes of the user `mircoservice` would have missed them.

> **Hidden process:** `.strokes`
>
> **Processes from the attacker's folder:** `2`

### Step 5: Look for hidden files in the root directory

```bash
ls -a / | grep "^\."
```

Apart from `.` and `..`, which exist in every folder, there was one file:

```
.systmd
```

It is the same trick again. It looks like `systemd`, a real Linux system program, but the `e` is missing. The dot is part of the name.

> **Hidden file:** `.systmd`

### Step 6: Find the malicious services

My first try was to list all services. That list was too long, and I picked normal ones, Avahi and Bluez. So I filtered it. Most entries are only links to services that came with Ubuntu. This command shows just the real files, and what each of them starts:

```bash
find /etc/systemd/system -maxdepth 1 -type f -name "*.service" -exec grep -H "ExecStart=" {} \;
```

Two of them start something from the attacker's folder:

| Service | Starts |
|---|---|
| `backup.service` | `/home/mircoservice/backup/sys_backup` |
| `strokes.service` | `/home/mircoservice/.tmp/.strokes` |

The name `backup` sounds harmless. The path shows who it belongs to.

> **Suspicious services:** `backup.service, strokes.service`

### Step 7: Find out when the account was created

New accounts are recorded in the authentication log:

```bash
sudo grep -ah "new user" /var/log/auth.log* | grep "mircoservice"
```

The line starts with the date and time.

> **Account created:** `PASTE_DATE_HERE`

### Step 8: Find out who connected

I searched the same log for SSH entries about this account:

```bash
sudo grep -ah "sshd" /var/log/auth.log* | grep "mircoservice"
```

The same address appears again and again, on August 13 between 22:15 and 22:16.

> **IP address:** `10.11.75.247`

**Counting the failed logins** was harder than it looks:

| How I counted | Port 64855 | Port 64871 | Total |
|---|---|---|---|
| Real attempts: `Failed password`, plus `message repeated 2 times` | 1 + 2 | 1 + 2 | 6 |
| Every log line about a failure | 4 | 4 | **8** |

The room accepts `8`. The log writes several lines about the same attempt, so the entries I saw add up to 6 wrong passwords. In a real report, I would write down how I counted.

> **Failed SSH logins:** `8`

### Step 9: Find the malicious package

The details of an installed package show what it is and who made it:

```bash
dpkg -s pscanner
```

```
Package: Pscanner
Version: 1.5
Maintainer: johnnyEng
Description: Secret_code{_tRy_Hack_ME_}
```

A normal package has a useful description. This one contains the secret code.

> **Malicious package:** `pscanner`
>
> **Secret code:** `{_tRy_Hack_ME_}`

---

## What did not work first

| What happened | Why | What I learned |
|---|---|---|
| My searches returned nothing, and `mircoservice` did not exist | I was on the AttackBox, not on the hacked machine | Check the prompt first. It has to say `ubuntu@cybertees` |
| `microservice` was rejected | I corrected the attacker's typo without noticing | Copy names, do not retype them |
| `systmd` was rejected | The dot was missing | The dot is part of the name |
| `avahi` and `bluez` were rejected | They are normal Ubuntu services | Look at what a service starts, not only at its name |

---

## Answers

| Question | Answer |
|---|---|
| Machine ID | `dc7c8ac5c09a4bbfaf3d09d399f10d96` |
| Backdoor account | `mircoservice` |
| Cronjob | `@reboot /home/mircoservice/printer_app` |
| Hidden process | `.strokes` |
| Processes from the account's directory | `2` |
| Hidden file in the root directory | `.systmd` |
| Suspicious services | `backup.service, strokes.service` |
| Account created | `PASTE_DATE_HERE` |
| IP address of the SSH connections | `10.11.75.247` |
| Failed SSH logins | `8` |
| Malicious package | `pscanner` |
| Secret code | `{_tRy_Hack_ME_}` |

---

## How the attacker stayed in

```
mircoservice account  ->  login over SSH
cronjob (@reboot)     ->  printer_app
strokes.service       ->  .strokes
backup.service        ->  sys_backup
```

There are several ways back in. Removing only one of them would not stop the attacker.

## MITRE ATT&CK

| Technique | Name | Evidence |
|---|---|---|
| [T1136.001](https://attack.mitre.org/techniques/T1136/001/) | Create Account: Local Account | `mircoservice` |
| [T1053.003](https://attack.mitre.org/techniques/T1053/003/) | Scheduled Task, Job: Cron | `@reboot` job |
| [T1543.002](https://attack.mitre.org/techniques/T1543/002/) | Create or Modify System Process: Systemd Service | `backup.service`, `strokes.service` |
| [T1564.001](https://attack.mitre.org/techniques/T1564/001/) | Hide Artifacts: Hidden Files and Directories | `.tmp`, `.strokes`, `.systmd` |
| [T1036](https://attack.mitre.org/techniques/T1036/) | Masquerading | Names that imitate real programs |

## What I would do next

1. Isolate the server from the network and save a copy of the disk and memory as evidence.
2. Block `10.11.75.247` and search for it in the logs of other servers.
3. Rebuild the server from a clean image. The attacker had programs running as root, so deleting single files is not enough.
4. Change all passwords and SSH keys that were used on it.
5. Set up alerts for new accounts, new services and changes to cronjobs.

---

## Lessons learned

- Read names letter by letter. Attackers count on you reading over a typo.
- One finding leads to the next. Search for it everywhere.
- Judge a service or process by its path, not by its name.
- Always check which machine you are on.

---

<p align="center">Author | Gresa Hisa</p>
