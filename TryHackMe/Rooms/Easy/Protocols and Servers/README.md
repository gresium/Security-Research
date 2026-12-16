# Protocols and Servers

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Protocols and Servers](https://tryhackme.com/room/protocolsandservers)

## What you learn

The room introduces Telnet, HTTP, FTP, SMTP, POP3, and IMAP through client-server examples. It highlights how plaintext protocols can expose passwords and other data to anyone able to observe the traffic.

## Tools

- TryHackMe AttackBox and attached lab machine
- Telnet client
- Browser or `curl` for HTTP
- FTP and email clients/commands used in the lesson
- Wireshark only if the task provides traffic to inspect

## Room workflow

1. Start the AttackBox and lab machine. Follow each protocol task in order and connect only to the service and port specified by the room.
2. In the Telnet task, connect to the lab service and observe the server greeting or prompt. Note that Telnet itself does not encrypt the session.
3. For HTTP, identify the request line, headers, and response. Compare with HTTPS conceptually: HTTPS carries HTTP over TLS.
4. In the FTP task, identify the control connection and the commands/responses used to list or retrieve files. Do not expose real credentials; use only room-provided values.
5. For SMTP, POP3, and IMAP, identify each service's role in sending or retrieving email and follow the task's sample commands or exchange.
6. For each protocol, note whether authentication or content is sent in cleartext and what a network observer could learn. Use that evidence to explain why secure alternatives are preferred.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/protocolsandservers)
- [TryHackMe: Protocols and Servers 2](https://tryhackme.com/room/protocolsandservers2)