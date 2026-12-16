# Networking Secure Protocols

## Room objective
This completed room contrasts insecure plaintext protocols with secure alternatives and explains how encryption and authentication protect data in transit. It covers secure web, email, remote-access, and file-transfer protocols.

## Walkthrough
1. **Establish the threat.** Plaintext protocols can expose credentials and content to an observer on the path. Identify what information is transmitted and who could observe it.
2. **Compare protocol pairs.** Review HTTP/HTTPS, FTP/SFTP or FTPS, Telnet/SSH, and email transport/access protocols such as SMTP, IMAP, and POP3 with their TLS-protected variants.
3. **Understand TLS's role.** TLS encrypts the channel, checks integrity, and authenticates a server certificate. It does not verify that the website's application logic is safe.
4. **Inspect a connection.** Use the room's protocol examples or packet view to identify the handshake, certificate, and protected application stream. Do not expect encrypted payloads to be readable in a capture without session keys.
5. **Check configuration.** Consider certificate validity, hostname match, supported versions/ciphers, and whether credentials are sent before encryption begins.
6. **Choose the correct mitigation.** Replace insecure protocols, enforce TLS, validate certificates, and disable downgrade paths. For remote administration, use SSH rather than Telnet.

## Notes
Record the protocol, what it protects, what it does not protect, and the evidence visible in the room. “Encrypted” does not eliminate endpoint compromise, weak authentication, or authorization flaws.