# Networking Core Protocols

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does a device have an IP address but no working website access?**

## Evidence review

1. In Wireshark group DHCP messages by transaction ID. Read the offered address and selected server, then check the final ACK. An offer alone does not confirm configuration.
2. Compare the ACK’s subnet, default router and DNS options with the first DNS lookup and subsequent connection. Identify the earliest stage lacking a usable result.

## Why DHCP succeeds while browsing fails

> **Illustrative evidence** · A client has a lease and reaches its gateway but cannot resolve names.

1. Open the DHCP ACK in the capture and expand the options. Record the assigned address, mask, router and DNS server separately. Each field answers a different part of the connectivity question.
2. Apply `dns.flags.response == 0` and compare the destination of a conventional DNS query with option 6. A local stub or VPN can change the actual path.
3. Match the transaction ID and endpoints to a reply. Read the response code before treating all failures alike.

**Interpretation** — NXDOMAIN is a reply from a resolver. A timeout means no matching reply was seen within the observed window. Check capture location before assuming the server failed.

## Assessment

> **Potential impact** · An incorrect resolver option can interrupt every new lease even when address allocation looks healthy.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Validate DHCP option sets alongside address pools and monitor the whole name-resolution path. |

## Retest

Review a fresh lease, a DNS answer and a completed application request from the same client.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## What the room teaches

How common protocols support everyday network services and what their traffic tells an analyst. The room covers core services such as DNS, HTTP(S), FTP, and email protocols.

## Tools

- **TryHackMe lesson diagrams and questions:** primary way to inspect protocol roles and ports.
- **Wireshark (if a capture is supplied):** follow a conversation and inspect protocol fields.
- **Terminal utilities (where requested):** `nslookup` or `dig` for DNS and `curl -I <URL>` for HTTP headers.

## Step-by-step workflow

1. For each protocol in the lesson, record its purpose, transport (TCP/UDP), common port, and whether the data is encrypted by default.
2. Trace DNS resolution: a client asks a resolver for a name-to-address record, then connects to the resulting service. Use `dig <domain> A` or `nslookup <domain>` only for a domain specified by the room.
3. Compare HTTP and HTTPS. Inspect response headers with `curl -I` when a task provides a reachable URL; HTTPS protects transport with TLS but does not make an insecure application safe.
4. Distinguish FTP control/data connections and plaintext exposure from encrypted alternatives such as SFTP or FTPS.
5. Identify the roles of SMTP (sending/relaying mail), IMAP (mailbox access/synchronization), and POP3 (mail retrieval), including their secure variants.
6. If a packet capture is provided, filter by protocol or port, follow the conversation, and use packet fields to confirm the answer.
7. Complete the questions from the task evidence and note insecure plaintext protocols that expose credentials or content to anyone able to observe the link.

## Protocol evidence
For each protocol, note its purpose, transport, common port, message type, and whether it sends data in cleartext. In a packet capture, filter by host/port, then follow the relevant stream to see the request and response. Compare DNS query/answer, HTTP request/response, and email transfer behavior from the room. Do not infer protocol solely from port; alternate ports and tunnels exist. Explain what a defender could learn from the traffic and whether TLS protects the content.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
