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

## Verify secure communication
For HTTPS or another TLS service, inspect the negotiated protocol and certificate identity; confirm hostname match, issuer chain, and expiry. For SSH, verify the server host key rather than accepting a changed key blindly. Compare protected and plaintext examples from the room and state which fields remain visible (addresses, ports, timing) even when content is encrypted. A secure protocol can still be misconfigured or paired with weak authentication; record those residual risks separately.

## Encrypted traffic with a certificate warning

**Practice scenario** · A browser reaches a TLS endpoint whose certificate covers www.example.org while the requested name is api.example.org.

1. Open the browser certificate viewer and copy the host portion of the requested URL. Leave out the port and path because neither belongs in a DNS name match.
2. Expand Subject Alternative Name. Compare each DNS entry against api.example.org, including any applicable wildcard.
3. Check the validity dates against the device clock and inspect the issuer chain separately. A certificate can pass both checks yet name the wrong host.

**How to verify** · A certificate covering only www.example.org fails the API name check. Keep verification enabled and correct the certificate or binding.

[Back to Easy rooms](../README.md)
