# Hashing Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Does a changed digest mean a file was tampered with?**

## Evidence review

1. Record the hash algorithm and digest immediately after acquiring a file. Hash a working copy before any editor or text conversion touches it.
2. When hashes differ, compare lengths and the first differing byte. Inspect final newlines, byte order marks and text encoding before attributing intent.

## Two identical-looking files hash differently

> **Illustrative evidence** · One text file ends in LF and another in CRLF.

1. In Python compare `b'Hi\n'.hex()` and `b'Hi\r\n'.hex()`. The extra 0d is a carriage return that ordinary text viewers can hide.
2. Import hashlib and calculate `hashlib.sha256(b'Hi\n').hexdigest()`. Repeat using the CRLF bytes. Keep the encoding fixed.
3. Compare the byte lengths and digests. The hash covers every byte including the final line ending.

**Interpretation** — The files are three and four bytes long and their digests differ. A digest mismatch establishes different bytes without identifying the cause.

## Assessment

> **Potential impact** · A text-mode transfer can invalidate a signature or break evidence continuity without changing visible words.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Preserve originals byte for byte and perform transformations only on documented working copies. |

## Retest

Verify an exact copy against the original. Convert line endings in a disposable example and document the byte difference.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## What the room teaches

Cryptographic hash functions, integrity verification, and password-hash concepts. A hash is a one-way digest, not encryption: it has no key that reverses it.

## Tools

- **sha256sum / md5sum:** calculate local file digests for integrity comparisons.
- **John the Ripper or an approved hash-identification utility:** used only in the room's supplied password-hash exercises.
- **Provided hashes and wordlists:** use the lab's data, not real account hashes.

## Step-by-step workflow

1. Read the task's definition of a hash and distinguish hashing from encryption and encoding.
2. Calculate a digest for a sample file using `sha256sum <FILE>`. Change one byte and hash it again to observe the avalanche effect.
3. Compare two digests to verify whether files match; matching hashes are evidence of integrity, subject to the algorithm's collision properties.
4. For a supplied password hash, identify its format using the clues or tool the room teaches. Do not assume the hash type from its length alone.
5. If the task asks you to recover a lab password, use the provided wordlist with the instructed tool. For John, the general pattern is `john --wordlist=<WORDLIST> <HASH_FILE>`, then `john --show <HASH_FILE>`.
6. Explain why a password hash should be salted and processed with a password-hashing algorithm such as Argon2id, scrypt, bcrypt, or PBKDF2 rather than a fast general-purpose digest.
7. Record the algorithm, input, output, and answer evidence for each task.

## Hash verification workflow
Calculate a file digest with the algorithm specified by the task, then compare it with the supplied/reference value. A one-character file change should produce a very different digest. Recognize that password hashes require salts and a slow adaptive function; fast general hashes such as MD5/SHA-1 are unsuitable for password storage. If two files have the same digest, that supports integrity comparison but does not prove origin or safety.

## Practical analysis workflow

Use the room's supplied target or sample only. Start with the default invocation and inspect the tool's help or room prompt to understand inputs, outputs, and safe scope. Change one option at a time and retain the exact command, selected file or host, and the output lines that support the answer. If results differ from expectations, validate the input path, permissions, target availability, and tool version before escalating options.

Finish by translating the output into a security conclusion: what was discovered, what evidence supports it, and what action should follow. Do not treat a tool result as proof by itself; manually verify the relevant finding and record limitations such as false positives, incomplete coverage, or missing telemetry.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
