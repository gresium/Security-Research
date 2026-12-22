# Top of the Stairs — TryHackMe Write-Up

## Room Overview

This room covers Linux privilege escalation through a vulnerable version of `sudo`. The lab begins with a low-privilege account on Techo's relay box. Enumeration identifies the installed sudo version and the `chroot` option used by CVE-2025-32463. The room then provides two files in the account's home directory that demonstrate the exploit chain.

The lab was completed in the authorized TryHackMe environment. Use the target assigned to your own active deployment; IP addresses can change between sessions.

## Objectives

- Identify the current account and its user and group IDs.
- Check the installed sudo version and relevant command-line options.
- Understand how the `--chroot` option relates to CVE-2025-32463.
- Inspect the lab-provided `library.c` and `exploit.sh` files.
- Run the supplied lab script and verify the resulting privilege level.
- Read the root-owned flag and identify the room's defensive lesson.

## 1. Establish the Starting User

The SSH session starts as `bandit-hunter`. I checked the account identity with:

```bash
id
```

The pre-escalation output identifies the account as UID 1001:

```text
uid=1001(bandit-hunter) ...
```

This establishes the baseline. Later, the same command can confirm whether the effective identity changed to root.

## 2. Enumerate the Sudo Version

I checked the installed version:

```bash
sudo --version
```

The installed version reported by the box was:

```text
1.9.15p5
```

**Answer:** `1.9.15p5`

The version matters because the room connects it to a known sudo vulnerability. Version enumeration is a lead, not proof by itself: the next step is to identify the relevant option and understand how the provided lab files use it.

## 3. Identify the Relevant Sudo Option

I viewed the command-line help:

```bash
sudo --help
```

The help maps the short option `-R` to the long option `--chroot=directory`. The room's exploit abuses this chroot option.

**Answer:** `--chroot`

The option is used to change the root directory before running a command. In this lab, the vulnerable handling of that path is the route to privilege escalation.

### Command-line correction

The version number is output from `sudo --version`; it is not a command to put after `sudo`. Likewise, `-R` and `--chroot` are options to sudo, not commands that work on their own. The lab's supplied driver script performs the intended sequence, so the task is not to type the version number as a command.

## 4. Understand the Exploit Files

The room leaves two files in the home directory:

- `library.c`: source for a shared library with a constructor function.
- `exploit.sh`: a driver script that prepares the temporary directory structure, builds the shared library, and triggers the vulnerable sudo behavior.

The files can be inspected in the terminal editor:

```bash
nano library.c
nano exploit.sh
```

Press **Ctrl+X** to exit nano.

### What `library.c` does

The constructor is designed to run automatically when the shared library is loaded. In the room's explanation, it calls:

```c
setreuid(0, 0);
setregid(0, 0);
```

It then starts `/bin/bash`. The purpose of these calls is to set the process user and group IDs to 0, which represent root.

### What `exploit.sh` prepares

The driver script stages the pieces used by the lab:

1. Creates a temporary scratch directory and a fake root directory.
2. Copies `/etc/group` into the fake root so group lookups continue to resolve.
3. Places a crafted `nsswitch.conf` in the fake root.
4. Compiles `library.c` as a shared object named to match the lookup that the crafted configuration requests.
5. Triggers sudo's chroot handling with the room's `sudo -R woot woot` invocation.

The room explanation describes this as path resolution taking place before the policy check. That lets the vulnerable flow load the attacker-controlled shared object; its constructor then starts a root shell.

This is why simply typing `sudo -R nsswitch.conf` at the prompt is not the lab's intended step. The provided script builds the expected directory and library layout, then triggers the sequence.

## 5. Run the Lab-Provided Script

From the home directory, I ran:

```bash
cd ~
./exploit.sh
```

The prompt changed from the ordinary account:

```text
bandit-hunter@techo-relay:~$
```

to a root prompt:

```text
root@techo-relay:/#
```

A changed prompt is a useful clue, but it should be verified with the account database output rather than trusted by itself.

## 6. Confirm Root Access

I ran:

```bash
id
```

The post-escalation output was:

```text
uid=0(root) gid=0(root) groups=0(root),1001(bandit-hunter)
```

UID 0 confirms that the process is running as root. The supplementary `bandit-hunter` group remains listed, but the effective user and primary group are root.

## 7. Read the Root Flag

With the verified root shell, I read the root-owned flag:

```bash
cat /root/flag.txt
```

The room returned:

```text
THM{Priv_esc1ng_to_the_grid}
```

## Confirmed Room Answers

| Question | Confirmed answer |
|---|---|
| What is the name of the all-powerful Linux account with user ID 0? | `root` |
| What command did the Baron Samedit flaw abuse? | `sudo` |
| A SUID program runs with the privileges of the file's what? | `owner` |
| Moving from an ordinary account directly to an admin account is what kind of privilege escalation? | `vertical` |
| What sudo version is installed on Techo's box? | `1.9.15p5` |
| Which sudo command-line option does CVE-2025-32463 abuse? | `--chroot` |
| What configuration file does the exploit place in the fake root? | `nsswitch.conf` |
| Which sudo release fixed CVE-2025-32463 in the room? | `1.9.17p1` |
| What flag is stored at `/root/flag.txt`? | `THM{Priv_esc1ng_to_the_grid}` |

## Concepts and Defensive Notes

### Root and UID 0

On Linux, the account named `root` normally has UID 0 and broad control over the machine. Confirming `uid=0(root)` with `id` is stronger evidence of a root shell than relying on a prompt that happens to display `#`.

### SUID and file ownership

The SUID permission bit causes a program to run with the effective user ID of the file's owner. If a root-owned executable has SUID set, it can run with root privileges even when started by another user. This is why SUID binaries need careful ownership, permissions, and review.

### Vertical privilege escalation

Vertical privilege escalation means moving from a lower-privilege account to a higher-privilege account, such as `bandit-hunter` to `root`. Horizontal escalation means moving to another account at roughly the same privilege level.

### Least privilege and patching

The room identifies sudo **1.9.17p1** as the release that fixed the demonstrated CVE. Updating affected software closes this specific path. Least privilege also reduces exposure: keep sudo permissions narrow, review which users can invoke privileged commands, and audit privileged binaries and their configuration.

## Result

The room was completed. The evidence captured in the screenshots shows the change from UID 1001 (`bandit-hunter`) to UID 0 (`root`) and the flag read from `/root/flag.txt`.

---

<p align="center">Author | Gresa Hisa</p>
