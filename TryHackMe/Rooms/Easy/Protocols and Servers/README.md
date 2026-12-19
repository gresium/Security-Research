# Protocols and Servers

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why did a mail server accept a message that never appeared in the inbox?**

## Evidence review

1. Separate the SMTP submission, relay, delivery and mailbox access stages. Capture the message identifier and each relay’s local queue identifier. Their values need not be identical.
2. Follow the final queue disposition into the mailbox store. Compare the delivery folder with the client’s subscribed folders and its last sync time.

## Mail accepted but missing from the inbox

> **Illustrative evidence** · A mail log shows SMTP acceptance while a user sees an empty inbox.

1. Copy the queue identifier from the receiving relay’s acceptance entry. One message can acquire another identifier as it moves between relays.
2. Follow the next delivery event. Distinguish a deferred retry from a successful handoff and record any replacement queue ID.
3. Compare the final delivery folder with the folders exposed by the user’s IMAP client. Quarantine may be outside the visible inbox.

**Interpretation** — A 250 response at the first relay confirms acceptance there. Only the final store event supports a claim about mailbox placement.

## Assessment

> **Potential impact** · A delivery problem can be mistaken for a compromised account or client failure.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Retain searchable relay handoff and final mailbox disposition records. |

## Retest

Compare a delivered, deferred and quarantined test message. Each must have a distinct final state and supporting timestamp.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
