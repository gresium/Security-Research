# Detecting Web Attacks

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which TryBankMe response actually contains the requested data?**

## Evidence review

1. Start in access.log and find the original request path and timestamp. The earlier /search illustration and the /account/changeusername.php investigation describe different events. Record the client address to separate concurrent sessions.
2. In the supplied capture compare the request’s q field with the logged query. Preserve the original encoding. Read the reassembled response table horizontally so the username and email belong to the same row.

**Estimated time:** 60 minutes
**Platform:** TryHackMe
**Official room:** Detecting Web Attacks

## Room objective

Investigate a breach at the fictional TryBankMe service by correlating a web server access log with a packet capture. The room moves from client-side and server-side attack concepts to log analysis, Wireshark analysis, and a simple WAF rule.

The lab files are on the desktop of the deployed room machine:

- `access.log` — request metadata, including timestamp, path, status, response size, referrer, and User-Agent.
- `traffic.pcap` — captured HTTP traffic, including form bodies and responses that are absent from the access log.

## Tools

- **TryHackMe lab desktop:** contains the two investigation artifacts.
- **Text editor / terminal:** inspect `access.log`; `head`, `tail`, and text search help narrow the file.
- **Wireshark:** filter HTTP packets, inspect request fields, and reconstruct request/response pairs with **Follow → HTTP Stream**.
- **URL decoder:** decode the `q` query value logged for the SQL injection request. Decode once and preserve punctuation.

## Task-by-task walkthrough

### Task 1 — Introduction

Read the objectives and prerequisites, start the lab machine, and submit the acknowledgment. The practical work uses basic web attack concepts, access-log reading, and packet inspection.

### Task 2 — Client-side attacks

The task distinguishes attacks against a user's behavior or device from attacks against a server. It introduces XSS, CSRF, and clickjacking, and explains why server logs and network captures may not show what happens inside a victim's browser.

For the questions, use the class name given in the opening definition, then the abbreviation of the attack the room explicitly calls the most common client-side attack.

### Task 3 — Server-side attacks

This section covers attacks against a web server, application code, or backend, including brute force, SQL injection, and command injection. The question about abusing forms to dump database contents refers to SQL injection.

### Task 4 — Log-based detection

1. Open `access.log` from the desktop. In a terminal, you can use:
   ```bash
   cd ~/Desktop
   head -n 20 access.log
   tail -n 20 access.log
   ```
2. Read the entries in timestamp order. Each line records fields such as client IP, timestamp, method/path, status code, response size, referrer, and User-Agent.
3. **Directory fuzzing:** near the beginning, find the burst of GET requests from one client to many different paths. Repeated 404s mixed with successful responses indicate path discovery. Read the User-Agent at the end of those lines; the room's investigation data identifies it as `FFUF v2.1.0`.
4. **Brute force:** find the repeated POST requests with a different User-Agent. The page being attacked is `login.php`. A changed response followed by a 302 redirect to `/account` marks the successful login; the access log does not show the submitted password.
5. **SQL injection:** near the end, find the request to `/account/changeusername.php`. Copy the value of its `q=` parameter and URL-decode it once. The complete decoded payload in the room is:
   ```text
   %' OR '1'='1
   ```

**Important path distinction:** `/search` appears in the room's earlier illustrative attack example. It is not the endpoint used by the TryBankMe investigation question. For the actual log question, inspect `/account/changeusername.php` and its `q` parameter.

### Task 5 — Network-based detection

1. Open `traffic.pcap` in Wireshark.
2. To narrow the capture to HTTP requests, use:
   ```wireshark
   http
   ```
   For the login submissions specifically, use:
   ```wireshark
   http.request.method == "POST"
   ```
3. Pair the successful login POST with its redirect and the following authenticated page. Keep form values private and cite only frame numbers.
4. To inspect the SQLi result, locate the HTTP request to `/account/changeusername.php` carrying the encoded `q` value from Task 4. Follow **that request's** HTTP stream and inspect the server response.
5. In the returned table, find the row whose username is `flag`; the flag is in that row's email field. Do not search for a `/search` request, and do not assume unrelated adjacent packets belong to this exchange. Use the stream tied to `changeusername.php`.
6. If you see no flag, return to the packet list, clear the filter, find the `changeusername.php` request by URI, and follow its matching HTTP stream. The response body may be compressed; Wireshark normally decodes HTTP content automatically. Confirm you are viewing the server-to-client response, not only the request.

The password written in the illustrative attack sequence is not the answer to this investigation. Use the credential in the successful login stream from the supplied PCAP.

### Task 6 — Web Application Firewall

A WAF examines and filters web requests before they reach the application. The task asks for a rule matching a User-Agent and blocking the request. Use the two-line structure shown in the room, replacing the sample value with `BotTHM`:

```text
IF User-Agent CONTAINS "BotTHM"
THEN block
```

The lesson also discusses reputation checks, custom application rules, rate limiting, and challenge-response controls. A User-Agent rule alone is not reliable because an attacker can change that string.

### Task 7 — Conclusion

Complete the final confirmation and check that the room progress reaches 100%.

## Investigation notes

- Access logs can show request metadata and logged query strings, but usually omit POST bodies and response contents.
- Packet captures can reveal HTTP form data and server responses that are unavailable in access logs.
- Correlate by timestamp, endpoint, client, and response behavior; packet rows beside each other are not automatically the same application transaction.
- Preserve each answer's evidence: the log line, HTTP request, matching response, or decoded database row.

## Finding the right response

> **Illustrative evidence** · Frame 41 GET /account/changeusername.php?q=… → frame 46 · frame 48 GET /style.css → frame 50

1. Open the exercise capture and enter `http.request.uri contains "changeusername.php"` in the display filter. This matches the path even when parameters differ.
2. Expand HTTP on the relevant request. Note the linked response frame and clear the filter. The response has no request URI, so the original filter hides it.
3. Press Ctrl+G, enter the linked frame number and inspect the reassembled body. Match cells within one table row. A TCP stream can contain several replies.

**Interpretation** — Frame 46 is the relevant reply here. If there is no link, follow the TCP stream and match the request in sequence. Never assume the next packet is the response.

## Assessment

> **Potential impact** · A 200 entry alone cannot establish disclosure. Returning records unrelated to the authorised operation can expose account details.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Bind query values safely and limit the response schema to fields required for the operation. |

## Retest

Use synthetic records with distinguishable values. Confirm the correct row appears in the permitted response and no unrelated records appear in validation errors.

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
