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

## Practical analysis workflow

Start by identifying the lab interface, target address, and whether the task uses live traffic or a supplied capture. Establish a normal baseline first. Then vary one factor at a time—destination, protocol, port, flag, or filter—and compare the resulting packets or command output. Preserve the exact command and relevant output so the finding can be repeated.

When a result is unexpected, check name resolution, routing, interface selection, local firewall behavior, and whether the target is reachable before changing scan options. Explain what the evidence proves and what it does not prove: a filtered port does not establish that a service is absent, and a single response is not a complete inventory.
