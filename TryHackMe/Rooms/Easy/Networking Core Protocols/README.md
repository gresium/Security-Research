# Networking Core Protocols

**Difficulty:** Easy
**Platform:** TryHackMe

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

## Practical analysis workflow

Start by identifying the lab interface, target address, and whether the task uses live traffic or a supplied capture. Establish a normal baseline first. Then vary one factor at a time—destination, protocol, port, flag, or filter—and compare the resulting packets or command output. Preserve the exact command and relevant output so the finding can be repeated.

When a result is unexpected, check name resolution, routing, interface selection, local firewall behavior, and whether the target is reachable before changing scan options. Explain what the evidence proves and what it does not prove: a filtered port does not establish that a service is absent, and a single response is not a complete inventory.
