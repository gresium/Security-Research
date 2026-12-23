# Network Security Protocols

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Does encryption cover the entire service path?**

## Evidence review

1. Draw browser to gateway and gateway to backend as separate connections. Label the party that terminates each encrypted session. The browser’s certificate describes only the connection it negotiated.
2. Read the gateway’s upstream transport and certificate verification settings. Compare the service identity it expects with the backend’s certificate. An encrypted leg still needs peer authentication.

## Encrypted on which segment?

> **Illustrative evidence** · A browser uses HTTPS to a gateway and the gateway forwards plain HTTP to an internal service.

1. Draw two arrows, browser to gateway and gateway to service. Label where each connection begins and ends so TLS termination is explicit.
2. Read the browser certificate subject and compare it with the gateway host. Then inspect the gateway’s upstream transport configuration separately.
3. Compare each leg with the data classification requirement. For an encrypted upstream leg verify that certificate and hostname checks are enabled.

**Interpretation** — The browser can confirm only its own protected connection. Plain HTTP on the backend leaves the second leg without transport encryption.

## Assessment

> **Potential impact** · A trusted public connection can conceal an unprotected internal leg carrying the same business data.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Require authenticated transport on sensitive internal connections and maintain the appropriate trust store. |

## Retest

Review both connection records and a staging certificate mismatch fixture. The valid backend should work and the unexpected identity should be rejected.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
