# John the Ripper: The Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What does a zero-result password audit tell the reviewer?**

## Evidence review

1. Read the aggregate audit summary without copying passwords or hash material. Identify submitted rows, duplicates, parser rejections and unique accepted records.
2. Check whether the categories overlap before calculating coverage. Compare the accepted population with the intended account inventory. A completed task can still have evaluated only part of the input.

## Interpreting an empty audit result

> **Illustrative evidence** · A password audit summary reports zero recovered entries.

1. Read the audit input summary and separate total records, duplicates, rejected rows and accepted unique records. Check whether the categories overlap.
2. Reconcile the counts before interpreting the result. For 100 rows with 15 duplicates and five separate rejections, only 80 unique rows remain.
3. Calculate coverage using the intended population. Explain rejected formats and missing records without publishing any account material.

**Interpretation** — Zero recovered among 80 evaluated entries is a narrower conclusion than zero among 100 submitted rows. If none were accepted, the audit provided no coverage.

## Assessment

> **Potential impact** · A zero-result summary can create false assurance if formats were rejected or accounts were omitted.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Report coverage explicitly, protect audit material and prioritise modern password storage and MFA. |

## Retest

Reconcile a synthetic inventory with known duplicates and unsupported records. Confirm the report differentiates no coverage from no findings.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room summary

This completed tool room progresses from hash terminology and setup to cracking basic hashes, Windows authentication hashes, Linux shadow hashes, single-crack mode, custom rules, password-protected ZIP/RAR archives, and SSH private keys.

## Tools and input files

- John the Ripper
- `unshadow` for combining supplied passwd and shadow files
- `zip2john`, `rar2john`, and `ssh2john` converters where required
- The room's downloaded task archive and wordlist (commonly `rockyou.txt`)

Work only on the room's downloaded artifacts. Keep originals untouched.

## Walkthrough

### 1. Establish the hash vocabulary

Separate hashing from encryption: hashes are one-way digests used for verification, while encryption is reversible with a key. Note that identical plaintexts can produce different password hashes when salts are used. Identify what the exercise supplies before choosing a format.

### 2. Crack basic hashes

Place the provided digest in a text file and run John with the matching format and wordlist. When the format is unknown, use John’s format identification helpers and the room’s context rather than blindly trying every mode.

```bash
john --wordlist=/usr/share/wordlists/rockyou.txt --format=<format> hashes.txt
john --show --format=<format> hashes.txt
```

A result is not proven until John reports it for the correct input file and format.

### 3. Windows and Linux password hashes

For Windows authentication hashes, use the format and supplied hash data described by the task. For Linux, combine the supplied account and shadow data when needed:

```bash
unshadow passwd.txt shadow.txt > unshadowed.txt
john --wordlist=/usr/share/wordlists/rockyou.txt unshadowed.txt
john --show unshadowed.txt
```

Record which account a recovered password belongs to; avoid confusing usernames or hash rows.

### 4. Single-crack mode and custom rules

Single mode uses account information as candidate material. Custom rules transform candidate words—for example, by applying case changes, suffixes, or substitutions. Read the rule syntax and test it on the room data; broader rules increase runtime and should be used deliberately.

### 5. Archives and SSH keys

Convert each protected artifact into a John-readable hash before cracking:

```bash
zip2john protected.zip > zip.hash
rar2john protected.rar > rar.hash
ssh2john id_rsa > ssh.hash
john --wordlist=/usr/share/wordlists/rockyou.txt zip.hash
```

Use the corresponding converter available in the lab for the archive or key type, then pass the output to John. A cracked archive password unlocks the archive; a cracked SSH-key passphrase protects access to the private key—it is not itself the key.

## Results and lessons

The exercises show why identifying the input format and choosing a suitable wordlist/rule are essential. Cracking success depends on password predictability, hash design, and available compute. Defenses include long unique passwords, salted adaptive password hashing, protecting private keys with strong passphrases, and MFA.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
