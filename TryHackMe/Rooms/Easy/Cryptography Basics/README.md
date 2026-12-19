# Cryptography Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What protection remains if the key sits beside the archive?**

## Evidence review

1. Draw the data path from plaintext to encrypted storage and back. Mark every point where an identity can obtain the file, a usable key or the recovered plaintext.
2. Compare effective group access to each component. A wrapped key has a further authorisation boundary. Check whether the same account can also unwrap it.

## What encryption alone leaves open

> **Illustrative evidence** · An encrypted archive is stored beside its decryption key in the same shared folder.

1. List the users who can read the archive. Expand group membership because inherited grants also count.
2. Make a second list for the decryption key. Take the intersection to identify users who could obtain both components.
3. Review where the key is unlocked and whether a separate authorisation step is required. A wrapped key can have additional protection.

**Interpretation** — If the same broad group can read the archive and an unprotected key, separate key custody. Verify that an authorised recovery still works.

## Assessment

> **Potential impact** · A shared folder can collapse the separation between protected data and decryption authority.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Keep key custody separate from ordinary storage and restrict decryption to approved workloads. |

## Retest

Verify that an archive reader cannot obtain protected plaintext while an authorised recovery operation still works.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces cryptographic goals and the difference between encoding, hashing, encryption, and digital signatures. It uses basic tools and examples to show how keys and algorithms protect information.

## Walkthrough
1. **Classify the operation.** Encoding changes representation; hashing creates a one-way digest; encryption protects confidentiality and is reversible with a key; a signature provides authenticity and integrity verification.
2. **Compare symmetric and asymmetric cryptography.** Symmetric encryption uses one shared secret key. Asymmetric cryptography uses a public/private key pair and supports key exchange and signatures.
3. **Work through a cipher example.** Identify plaintext, ciphertext, algorithm, and key. Decrypt only when the correct key and mode are known; a successful-looking output may still be wrong.
4. **Inspect hashes.** Use a command such as `sha256sum FILE` to calculate an integrity digest. Hashes do not hide the file and cannot be reversed to recover arbitrary plaintext.
5. **Review key handling.** A strong algorithm cannot compensate for exposed, reused, or weak keys. Store private keys securely and rotate compromised secrets.
6. **Apply TLS concepts.** Understand that TLS combines certificates, asymmetric methods, and symmetric session encryption to secure a connection.

## Notes
Record algorithm, key type, intended security property, and assumptions. Do not describe Base64 as encryption or a hash as encrypted data.

## Verify the crypto operation
For each room example, label plaintext, ciphertext/digest, algorithm, key, and intended property. Test a supplied hash with a checksum tool and compare the digest; do not try to decrypt it. For symmetric encryption, the same secret key is needed for decryption; for public-key examples, identify whether the operation is encryption or signing. If the task uses Base64, decode it as representation—not encryption. Secure key generation, storage, and rotation are part of the solution.

## Practical analysis workflow

Use the room's supplied target or sample only. Start with the default invocation and inspect the tool's help or room prompt to understand inputs, outputs, and safe scope. Change one option at a time and retain the exact command, selected file or host, and the output lines that support the answer. If results differ from expectations, validate the input path, permissions, target availability, and tool version before escalating options.

Finish by translating the output into a security conclusion: what was discovered, what evidence supports it, and what action should follow. Do not treat a tool result as proof by itself; manually verify the relevant finding and record limitations such as false positives, incomplete coverage, or missing telemetry.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
