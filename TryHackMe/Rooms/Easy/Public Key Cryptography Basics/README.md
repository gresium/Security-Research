# Public Key Cryptography Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Whose signature did the verifier actually accept?**

## Evidence review

1. Pair the package with its exact release version, platform and detached signature. An authentic signature for another build will still fail on the selected file.
2. Compare the public key fingerprint with a trusted publisher record obtained independently. Signature validity authenticates the supplied key relationship. The fingerprint establishes whose key it is.

## Which key verifies a release?

> **Illustrative evidence** · A publisher distributes a package, a detached signature and a public key.

1. Identify the release version and platform from the package name. A signature for another build will not match even if both builds are legitimate.
2. Compare the signing key fingerprint with an independently trusted publisher record. A key downloaded beside the package has no independent provenance.
3. Use the publisher’s verification tool on the detached signature and that exact file. Record the verification result and the signing key fingerprint separately.

**Interpretation** — A valid signature from an unverified key leaves the publisher uncertain. If verification fails, check the build and file integrity before trusting it.

## Assessment

> **Potential impact** · A valid signature under an untrusted key can give false reassurance about software origin.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Maintain trusted release keys and an explicit process for rotation and revocation. |

## Retest

Check the intended release, a changed copy and a valid package from an untrusted signer. Only the intended combination should pass.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room explains public/private key pairs, asymmetric encryption, digital signatures, key exchange, and the role of certificates in establishing trust.

## Walkthrough
1. **Generate or inspect a key pair** using the room's tool. Keep the private key confidential; the public key is meant to be distributed.
2. **Understand encryption direction.** A sender encrypts data with the recipient's public key; only the corresponding private key can decrypt it. In practice, public-key operations often protect a symmetric session key rather than bulk data.
3. **Understand signatures.** The signer creates a signature using the private key; others verify it with the public key. This supports authenticity and integrity, not confidentiality.
4. **Inspect a certificate.** Identify subject, issuer, validity dates, public key, and signature chain. A certificate binds a public key to an identity under a trust model.
5. **Review trust and revocation.** Validate hostname, issuer chain, expiration, and revocation where applicable. Possession of a public key alone does not prove who owns it.
6. **Apply to SSH/TLS.** Explain where keys authenticate users or servers and what happens if a private key or passphrase is compromised.

## Key distinction
Never share a private key to “prove” identity. Encrypting with a public key and signing with a private key are different operations with different goals.

## Key-pair exercise
Generate or inspect the room's key pair and confirm which file is public and which private. Demonstrate that public-key encryption is intended for the recipient and that the private key decrypts; for signatures, the private key signs and the public key verifies. Inspect certificate subject, issuer, validity, and public-key details. Never upload a private key or token to an online decoder. A certificate is useful only if its chain and hostname are validated.

## Practical analysis workflow

Use the room's supplied target or sample only. Start with the default invocation and inspect the tool's help or room prompt to understand inputs, outputs, and safe scope. Change one option at a time and retain the exact command, selected file or host, and the output lines that support the answer. If results differ from expectations, validate the input path, permissions, target availability, and tool version before escalating options.

Finish by translating the output into a security conclusion: what was discovered, what evidence supports it, and what action should follow. Do not treat a tool result as proof by itself; manually verify the relevant finding and record limitations such as false positives, incomplete coverage, or missing telemetry.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
