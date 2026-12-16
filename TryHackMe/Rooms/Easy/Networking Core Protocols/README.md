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

## Reference

[TryHackMe: Networking Core Protocols](https://tryhackme.com/room/networkingcoreprotocols)