# Linux Privilege Escalation

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which identities control the inputs of a privileged Linux job?**

## Evidence review

1. Read the approved service definition and identify its effective user, expected configuration and file ownership policy. Distinguish root-owned runtime code from changeable application data.
2. Review the effective permission report for each managed file and parent directory. A directory owner may govern replacement even if a file is read-only. Compare change authority with the designated maintainers.

## Reviewing a privileged maintenance job

> **Illustrative evidence** · A scheduled task runs as root and reads a configuration file maintained by another team.

1. Identify the maintenance job’s effective account from its service definition. Record the configuration files it is designed to load.
2. Compare the approved change owners with effective write permissions on those files and their parent directories. A directory can govern replacement independently of file contents.
3. Review the corrected access policy against a normal maintenance run. Confirm the job can read the configuration while changes remain limited to its maintainers.

**Interpretation** — A root-owned file alone cannot establish control of its replacement. Include the directory policy and the authorised update process in the review.

## Assessment

> **Potential impact** · An unintended writer can influence operations carried out with more authority than the writer normally holds.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Limit changes to trusted maintainers, use a narrowly scoped service identity and protect the configuration delivery process. |

## Retest

Check the managed job still reads its settings while an ordinary account’s access review shows no modification or replacement rights.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Overview

The room provides an intentionally misconfigured Debian host for practicing Linux privilege escalation. Work methodically from host and account enumeration to the specific weakness demonstrated in each task. Verify that a candidate is usable by the current account before attempting it.

## Tools

- SSH and a shell on the assigned Debian machine.
- Linux built-in tools such as `id`, `sudo`, `find`, `ps`, and file-permission utilities.
- LinPEAS only if the room or your own enumeration plan calls for it; review automated findings manually.

## Workflow

1. **Connect and establish context:** use only the room credentials. Record `whoami`, `id`, `hostname`, `uname -a`, and the current directory.
2. **Inspect privileges:** run `sudo -l` as permitted and review group membership, readable files, writable paths, scheduled tasks, services, and SUID/capability findings.
3. **Validate each lead:** note the file owner, mode, version, and whether the current user can influence the relevant executable, script, or configuration. A suspicious item alone is not an escalation path.
4. **Follow the task’s technique:** the room presents techniques as separate exercises. Use its provided hints and commands, changing only what is necessary in the disposable VM.
5. **Verify the result:** confirm the effective identity with `id` or `whoami` and collect the requested flag/evidence.
6. **Explain prevention:** apply least privilege, correct file ownership and permissions, restrict sudo rules, patch vulnerable software, and secure scheduled jobs/services.

## Notes

Keep a record of the exact enumeration command, finding, proof of exploitability, and remediation. Avoid persistence or changes unrelated to the challenge.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
