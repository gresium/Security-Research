# Public Key Cryptography Basics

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
