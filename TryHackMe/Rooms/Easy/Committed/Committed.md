# Committed

**Platform:** TryHackMe | **Type:** Challenge | **Difficulty:** Easy | **Topic:** Git forensics, secret exposure

## Summary

A developer accidentally committed sensitive code to a repository, and nobody remembered what or where. I searched the full Git history across all branches and recovered a hardcoded password. It had been removed in a later commit, but it was still readable in the history.

| Item | Detail |
|---|---|
| Finding | Hardcoded password in source code |
| Weakness | CWE-798: Use of Hard-coded Credentials |
| MITRE ATT&CK | T1552.001: Unsecured Credentials: Credentials In Files |
| Tools | `git`, `grep` |
| Access needed | Read access to the repository |

## Scenario

The lab VM provides the repository in `/home/ubuntu/commited`, both as a zip archive and as an extracted folder. The goal is to find the flag in the repository.

## Investigation

### 1. Open the repository

The repository sits one level deeper than the task folder. Git commands fail with `not a git repository` when run from the home directory.

```bash
cd /home/ubuntu/commited/commited
```

Browsing `.git/objects` by hand does not help, because Git stores its objects zlib-compressed. Git has to read them.

### 2. Search the full history

```bash
git log --all -p | grep -ani 'flag{\|thm{'
```

| Part | Purpose |
|---|---|
| `--all` | Covers every branch, not only the current one |
| `-p` | Prints the diff of each commit, including deleted lines |
| `grep -a` | Treats the output as text |
| `grep -n` | Shows line numbers |
| `grep -i` | Ignores upper and lower case |

### 3. Read the result

```text
57:-     password="flag{a489a9dbf8eb9d37c6e0cc1a92cda17b}" # Password Goes Here
66:-     password="flag{a489a9dbf8eb9d37c6e0cc1a92cda17b}", #password Goes here
75:-     password="flag{a489a9dbf8eb9d37c6e0cc1a92cda17b}",
98:+     password="flag{a489a9dbf8eb9d37c6e0cc1a92cda17b}" # Password Goes Here
109:+      password="flag{a489a9dbf8eb9d37c6e0cc1a92cda17b}", #password Goes here
120:+      password="flag{a489a9dbf8eb9d37c6e0cc1a92cda17b}",
```

- **`+` lines:** the password was added in three places.
- **`-` lines:** the same three lines were removed later. `git log` lists the newest commits first, so the removal appears above the leak.

## Flag

```text
flag{a489a9dbf8eb9d37c6e0cc1a92cda17b}
```

## Impact

Anyone who can clone the repository can recover the password, even though the current code no longer contains it. If the password is still valid, it gives access to whatever system it protects.

## Remediation

1. **Rotate the password first.** Treat it as compromised from the moment it was pushed.
2. **Clean the history** with `git filter-repo`, then force-push. Existing clones and forks keep the old history.
3. **Move secrets out of the code** into environment variables or a secrets vault.
4. **Block future leaks** with a `gitleaks` pre-commit hook and GitHub push protection.
5. **Check the access logs** of the affected system for use of the leaked password.

## Lessons learned

- Deleting a secret in a new commit does not remove it from the repository.
- Search all branches with `--all`, because plain `git log` only follows the current one.
- One command over the full history is faster and more complete than browsing files by hand.

---

<div align="center">

**Author | Gresa Hisa**

</div>
