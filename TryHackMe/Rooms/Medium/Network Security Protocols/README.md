# Network Security Protocols

## Room objective
This completed room reviews secure network protocol choices and the risks of outdated or misconfigured protocols. It connects protocol purpose, authentication, encryption, certificates, and packet evidence.

## Walkthrough
1. **Build a protocol inventory.** For each service in the room, record purpose, transport, port, authentication method, and whether payload data is protected.
2. **Inspect examples and captures.** Filter the supplied traffic in Wireshark by protocol/port, then follow a stream. Identify readable credentials or data in cleartext and compare against a TLS-protected exchange.
3. **Review certificates and TLS.** Check certificate subject/SAN, issuer, validity, and negotiated version when shown. TLS protects the channel only when the client validates the server and the endpoint configuration is sound.
4. **Compare secure alternatives.** Use SSH instead of Telnet, HTTPS instead of HTTP, and secure file-transfer/mail protocols in place of plaintext services. Confirm the correct alternative for the service rather than assuming a port change makes it secure.
5. **Assess residual risks.** Secure transport does not fix weak credentials, vulnerable applications, or excessive authorization. Map each threat to the layer that can address it.
6. **Report with evidence.** State the protocol, observed exposure or weakness, impact, and recommended configuration.

## Notes
Preserve the packet filter and exact evidence. Do not include real credentials in the report.

## Encrypted on which segment?

**Practice scenario** · A browser uses HTTPS to a gateway and the gateway forwards plain HTTP to an internal service.

1. Draw two arrows, browser to gateway and gateway to service. Label where each connection begins and ends so TLS termination is explicit.
2. Read the browser certificate subject and compare it with the gateway host. Then inspect the gateway’s upstream transport configuration separately.
3. Compare each leg with the data classification requirement. For an encrypted upstream leg verify that certificate and hostname checks are enabled.

**How to verify** · The browser can confirm only its own protected connection. Plain HTTP on the backend leaves the second leg without transport encryption.

[Back to Medium rooms](../README.md)
