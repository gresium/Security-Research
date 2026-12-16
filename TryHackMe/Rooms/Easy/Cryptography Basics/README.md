# Cryptography Basics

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