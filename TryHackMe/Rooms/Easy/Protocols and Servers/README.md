# Protocols and Servers

## Room objective
This completed room explains common application protocols and how servers provide services over a network. It covers protocol purpose, client/server exchanges, and security risks when credentials or content are sent without protection.

## Walkthrough
1. **Map service to protocol.** For each room service, identify its purpose, transport (TCP/UDP), common port, client, and server. Treat port numbers as conventions; verify the protocol from the response.
2. **Trace the exchange.** Use the room's terminal or packet examples to identify connection setup, request/command, response, and connection close. Note which side initiates each step.
3. **Review web and name services.** Relate HTTP to browser requests and DNS to hostname resolution. Distinguish name lookup from service communication.
4. **Examine email protocols.** Identify SMTP's sending role and IMAP/POP3's mailbox-access role. Check whether authentication and message content are protected by TLS.
5. **Assess plaintext exposure.** If a protocol sends credentials or content unencrypted, a network observer may capture it. Compare with SSH, HTTPS, and TLS-protected mail access.
6. **Use the lab tools.** Connect only to assigned service endpoints, inspect banners or packet captures, and document commands and responses. Avoid sending real credentials.

## Security takeaway
Service inventory is the starting point for attack-surface management. Replace plaintext protocols, restrict unnecessary listeners, patch services, and enforce strong authentication and authorization.

## Server-side interpretation
When the room demonstrates a protocol, identify the client command, server listener, request sequence, and response. Check whether authentication occurs before encryption and whether the server exposes version or configuration details. Compare the service port with its actual banner. If a capture is provided, inspect the application data and note which credentials or commands are visible. The defensive conclusion should include shutting down unnecessary services and replacing plaintext protocols, not merely changing the port.

## Practical analysis workflow

Start by identifying the lab interface, target address, and whether the task uses live traffic or a supplied capture. Establish a normal baseline first. Then vary one factor at a time—destination, protocol, port, flag, or filter—and compare the resulting packets or command output. Preserve the exact command and relevant output so the finding can be repeated.

When a result is unexpected, check name resolution, routing, interface selection, local firewall behavior, and whether the target is reachable before changing scan options. Explain what the evidence proves and what it does not prove: a filtered port does not establish that a service is absent, and a single response is not a complete inventory.
