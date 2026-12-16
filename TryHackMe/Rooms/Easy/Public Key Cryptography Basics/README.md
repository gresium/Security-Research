# Public Key Cryptography Basics

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

public/private key pairs, encryption, signatures, and trust. Explains asymmetric keys, public/private key pairs, and how they support encryption and digital signatures. It introduces the trust and key-management concepts behind public-key systems.


## Tools and how to use them

OpenSSL or provided key files only if the task requests.

## Room workflow

1. Identify which key is public and which must remain private in each task.\n2. Trace public-key encryption: sender encrypts with recipient's public key; recipient decrypts with their private key.\n3. Trace a digital signature: signer uses their private key; verifier checks with the public key.\n4. Inspect the provided key/certificate material using the room's tool; note subject, issuer, validity, and fingerprint when asked.\n5. Distinguish encryption from signing and explain how certificates bind identities to public keys.\n6. Answer from the task's key flow and record which key performs each operation.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Public%20Key%20Cryptography%20Basics%22)
