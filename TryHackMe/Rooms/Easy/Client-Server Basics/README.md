# Client-Server Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Where did the service request stop?**

## Evidence review

1. Copy the response’s request reference and timestamp. A browser receiving HTTP reached a responder, which may be an intermediary.
2. Match the reference in gateway and application logs. Compare upstream connect time, response time and status. Verify reference propagation using a successful request from the same interval.

## A connected client still gets an error

> **Illustrative evidence** · Client 503 request R8 · proxy R8 upstream timeout · application log has no R8

1. Start with the browser response and copy the request ID and timestamp. An HTTP response establishes that some component replied.
2. Search the proxy log for that exact ID. Compare upstream connect time with response time to distinguish setup from waiting for a reply.
3. Check whether the application normally logs that identifier and whether nearby requests are present. Missing evidence has meaning only if collection worked.

**Interpretation** — The proxy recorded an upstream timeout. A missing application row alone cannot distinguish an unreachable service from incomplete application logging.

## Assessment

> **Potential impact** · A gateway failure without trace context can lead responders to restart a healthy application.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Propagate a trusted request reference through each hop and log the failure stage. |

## Retest

Compare a successful request and an upstream timeout in staging. Both should identify the responding component.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room teaches the request/response model used by web, email, file-sharing, and other network services. It explains how clients initiate requests and servers listen on ports and return results.

## Walkthrough
1. **Identify the roles.** A client requests a resource or operation; a server provides a service. The same computer can act as a client for one connection and a server for another.
2. **Trace a request.** Identify the client address and ephemeral source port, the server address and listening port, the protocol, and the application data. Use a browser or a simple network tool from the room to observe the exchange.
3. **Understand ports.** IP addresses identify hosts; transport ports identify services or processes. A well-known port is only a convention—verify the actual service rather than assuming based on the port number.
4. **Distinguish protocols.** TCP provides a reliable ordered stream; UDP sends datagrams without the same connection guarantees. The application protocol defines how the data is interpreted.
5. **Observe response and failure.** A timeout, refusal, DNS failure, and application error are different conditions. Match the observed failure to name resolution, routing, transport, or server behavior.
6. **Relate to security.** An exposed listener increases attack surface. Authentication, authorization, encryption, patching, and network filtering operate at different layers.

## Lab notes
For each exchange, record source/destination, port, protocol, request, response, and the conclusion. Do not treat “port open” as proof that a service is vulnerable or that authentication has been bypassed.

## Follow one network exchange
Record client IP/ephemeral port, server IP/listening port, transport, and application protocol. For a browser request, the client initiates a connection to the server's service port; the server response uses the established flow. A refused connection means the host was reached but no service accepted that port; a timeout can indicate filtering or a route issue; a DNS error occurs before the connection. Use these distinctions to answer the room's troubleshooting examples. Do not infer service identity from a port number alone—check the response or service banner in the authorized lab.

## Practical analysis workflow

Confirm the target and whether the exercise uses a live lab host or a supplied capture. Establish a baseline, then vary one factor at a time: address, port, protocol, packet filter, or request type. Save the exact command or filter and the output that supports each answer. Check name resolution, interface, routing, and reachability before interpreting silence as evidence.

Correlate observations by timestamp, endpoint, and protocol. Explain what a result proves and its limits: for example, filtered traffic means no response was observed under those conditions, not necessarily that a service is absent. Restrict probes to the room machine and document the evidence needed to reproduce the result.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
