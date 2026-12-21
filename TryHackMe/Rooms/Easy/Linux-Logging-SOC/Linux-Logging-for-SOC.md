# Linux Logging for SOC

**Platform:** TryHackMe  
**Category:** SOC Level 1 — Linux Security Monitoring  
**Status:** Completed  
**Environment:** TryHackMe Linux Logging for SOC VM

## Overview

This room introduced common Linux log sources and showed how to use them to investigate host activity. The exercises covered system logs, authentication logs, package manager records, Bash history, runtime monitoring concepts, and auditd events.

The workflow throughout the room was to identify the log source named by the question, filter for a useful keyword, and then read the matching record in context. Linux distributions and logging configurations differ, so file paths and record formats can vary between systems.

## Working with text logs

### Time synchronization

I searched `/var/log/syslog` for NTP-related entries:

```bash
grep -i ntp /var/log/syslog
```

The matching systemd-timesyncd records showed the VM contacting `ntp.ubuntu.com`. Some entries reported that the service timed out while waiting for a reply. Those timeout messages still exposed the server domain being contacted.

### Yama kernel message

I filtered the same system log for Yama:

```bash
grep -i yama /var/log/syslog
```

The kernel entry contained the message `Yama: becoming mindful.` Yama is a Linux Security Module. Kernel log messages can help confirm that security components initialized or reported activity.

## Authentication logs

The authentication investigation used `/var/log/auth.log`, which records events such as SSH authentication, user management, and `sudo` activity.

### Repeated SSH failures

To find failed password attempts, I filtered for the failure phrase:

```bash
grep -i 'Failed password' /var/log/auth.log
```

I compared the source IP addresses and usernames across the results. Repeated failures from `10.14.94.82` involved multiple usernames. I checked the event wording carefully: entries such as `Accepted publickey` indicate a successful login and should not be counted as failed attempts.

### User added to the sudo group

I searched authentication records for account and group changes:

```bash
grep -Ei 'useradd|usermod|adduser|sudo' /var/log/auth.log
```

The relevant user creation and group membership records identified `xerxes` as the user added to the `sudo` group. Existing `sudo` commands from the `ubuntu` account were separate events and did not identify the newly created user by themselves.

## Common Linux logs

### Installed package version

The package manager log records package lifecycle events. I searched for `unzip`:

```bash
grep -i unzip /var/log/dpkg.log
```

The `status installed` record showed version `6.0-28ubuntu4.1`. Checking the final installed status distinguishes a completed installation from earlier unpacking or configuration events.

### Bash history

Bash can save commands in a user's `.bash_history` file. I inspected saved history files instead of relying on the current shell's `history` command, which only reports history for that shell session.

```bash
cat /home/ubuntu/.bash_history
sudo cat /root/.bash_history
```

If the relevant account is unclear, search available history files for the flag format:

```bash
sudo grep -R 'THM{' /home /root 2>/dev/null
```

The room's flag value is intentionally omitted from this write-up.

## Runtime monitoring

This section introduced system calls as the interface user-space programs use to request operations from the Linux kernel. The system call commonly used to execute a program is `execve`.

A typical user-space program cannot perform kernel-managed actions while bypassing system calls. It requests those actions through the kernel interface. Monitoring system calls can therefore provide evidence about process execution and other behavior that may not be clear from a process name alone.

## Auditd investigation

The auditd tasks used audit records to investigate file access and process creation. Useful record fields included:

- `type=SYSCALL` for system-call details.
- `type=EXECVE` for the executed command and its arguments.
- `type=PATH` for filesystem paths involved in an event.
- `comm` and `exe` for the process name and executable path.
- `a0`, `a1`, `a2`, and later fields for command arguments.
- `key` for an audit rule label that can be used to filter records.

### First access to `secret.thm`

The room identified the audit key `file_thmsecret`. I used it to narrow the search, then looked for the file path:

```bash
ausearch -i -k file_thmsecret | grep -n 'secret.thm'
```

The earliest matching file-access event gave the requested time: `08/13/25 18:36:54`.

If `ausearch` is unavailable in the current shell, search the audit log directly:

```bash
grep -i -C 5 'secret.thm' /var/log/audit/audit.log
```

In this VM, `ausearch` displayed a configuration permission warning before noting that it was using the built-in audit log. I checked whether matching records followed the warning before treating it as a failure.

### Original file downloaded with wget

Wget process creation was logged under the `proc_wget` key. I searched for the GitHub URL in those records:

```bash
ausearch -i -k proc_wget | grep -i -E 'github|wget'
```

When using the raw audit log, the equivalent search was:

```bash
grep -i -E 'github|wget' /var/log/audit/audit.log
```

In the `EXECVE` record, I used the final path component of the GitHub URL as the original filename. I did not use the local destination argument: the downloaded filename in the URL and the name used to save it locally can differ.

### Network range scanned with Naabu

There was no dedicated audit key for the scan. I searched the audit log for the tool name and inspected its process execution record:

```bash
grep -i -C 5 'naabu' /var/log/audit/audit.log
```

The `EXECVE` record for `./naabu` showed the scan arguments. I followed the `-host` option to its target value and identified the CIDR range as `192.168.50.0/24`.

This was separate from the earlier wget record, which mentioned Naabu in the download URL and local save path. The scan target appeared in the later Naabu execution arguments.

## Findings summary

| Investigation | Evidence source | Finding |
|---|---|---|
| Time synchronization | `/var/log/syslog` | `ntp.ubuntu.com` |
| Yama kernel message | `/var/log/syslog` | `Yama: becoming mindful.` |
| Repeated failed SSH logins | `/var/log/auth.log` | `10.14.94.82` |
| User added to `sudo` | `/var/log/auth.log` | `xerxes` |
| Installed `unzip` version | `/var/log/dpkg.log` | `6.0-28ubuntu4.1` |
| First access to `secret.thm` | auditd key `file_thmsecret` | `08/13/25 18:36:54` |
| Original wget filename | auditd key `proc_wget` | Extracted from the GitHub URL in `EXECVE` |
| Naabu scan range | Naabu `EXECVE` record | `192.168.50.0/24` |
| Bash history flag | User `.bash_history` file | Omitted from this write-up |

## Key takeaways

- Start with the log source named by the investigation question.
- Read matching entries in context; a single IP or username may appear in both successful and failed events.
- Package logs can contain several states for one package. Confirm the final installed state.
- Saved Bash history is different from the current shell's command history.
- Audit keys make targeted searches easier, but process names and arguments can still be searched when an event has no dedicated key.
- Read the full `EXECVE` record. A download URL, a local destination path, and a scan target can all appear near one another but represent different values.
- Long audit records may wrap in a terminal. Follow the complete argument value before recording a result.

## Defensive relevance

These log sources support host monitoring and incident response. Authentication records can expose repeated login failures, package logs can confirm software changes, and auditd can provide evidence of file access and process execution. Reviewing them together helps establish a timeline and distinguish ordinary system activity from actions that need further investigation.

## Limitations

The paths, events, and results documented here reflect the TryHackMe VM used for this room. Linux distributions and logging configurations vary, so equivalent events may appear in different files or formats on other systems.

<hr>

<p align="center"><strong>Author | Gresa Hisa</strong></p>

<hr>

