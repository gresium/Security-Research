# Detecting Web Attacks

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Detecting Web Attacks](https://tryhackme.com/room/detectingwebattacks)

## What the room teaches

This SOC investigation covers common web attacks, access-log detection, packet-level investigation, and web application firewalls. In the TryBankMe scenario, correlate the web server's `access.log` with the user's `traffic.pcap` to reconstruct directory fuzzing, a login brute-force, and SQL injection. Access logs can reveal request paths, status codes, timing, and User-Agent strings, while packet captures can expose request bodies and database traffic that the logs omit.

## Tools and what they do

- **Desktop text editor / terminal:** open the supplied `access.log`; search and compare entries by timestamp, path, status code, response size, and User-Agent.
- **CyberChef (URL Decode) or a local decoder:** decode an encoded SQLi value copied from the log without changing the original evidence.
- **Wireshark:** inspect `traffic.pcap`; display filters narrow packets, and **Follow Stream** reconstructs a conversation.
- **TryHackMe desktop files:** the room supplies the log and packet capture. Analyze those files rather than generating attacks against another system.

## Room walkthrough

### 1. Read the access log and reconstruct the sequence

1. Open `access.log` from the desktop. Keep the original unchanged.
2. Read entries chronologically. Note the client IP, timestamp, method/path, status, response size, referrer, and User-Agent.
3. Find the directory-fuzzing burst: repeated requests for different paths, often with many 404s and some 200 responses. The User-Agent on those lines answers the directory-fuzzing question.
4. Continue forward in time to the repeated login submissions. The page is the path receiving the burst of login attempts; compare status/size changes to identify the successful request and redirect.
5. For the SQLi question, search the log for **`changeusername.php`**. The task asks for the payload submitted to that form. Copy the complete parameter value from that request and URL-decode it once (CyberChef's **URL Decode**, or Python `urllib.parse.unquote()`). Preserve punctuation, quotes, and spaces exactly.
6. The room's teaching example also mentions SQLi against a `/search` form. That is an example attack sequence; it is not the endpoint named in the investigation question. Use the actual TryBankMe log evidence for `changeusername.php`.

### 2. Continue the investigation in Wireshark

1. Open the desktop file `traffic.pcap` in Wireshark.
2. Start with the display filter `http` to inspect web requests and responses. Sort by time and follow the same attack sequence you identified in the log.
3. To find the successful brute-force credential, inspect the login POST request/response sequence. Right-click a relevant packet and select **Follow → HTTP Stream**; inspect the request body and correlate the successful response with the log's redirect/status change.
4. For the stolen database flag, look for the MySQL exchange as well as HTTP. Try the Wireshark display filter `mysql`; if the dissector does not label it, use `tcp.port == 3306` and inspect the conversation.
5. Right-click a packet in the database conversation and use **Follow → TCP Stream** (or **Follow → MySQL Stream** if available). Read the client query and server response; the flag is in the database result returned in that conversation, not necessarily in the HTTP stream.
6. If a stream shows no flag, return to the packet list and choose the MySQL/database conversation associated with the SQLi timeline. Confirm the query and result packets belong to the same TCP conversation and inspect the opposite stream direction too.
7. Record the stream number and packet evidence for the recovered password and flag.

### 3. Understand the detection and visibility limits

- Access logs can show request metadata and often GET query strings, but usually do **not** contain POST bodies or the full database result.
- Packet captures can show HTTP bodies and database protocol exchanges when they are unencrypted and captured.
- XSS executes in a user's browser; server-side access logs may not show what the script did in that browser.
- A WAF can inspect web requests and apply signature, reputation, and rate-limit rules. A User-Agent block is only one indicator and can be evaded by changing the string.

## Evidence checklist

For each answer, keep the log line or packet/stream that proves it. Decode the SQLi payload once, and do not substitute a guess based on the room's illustrative `/search` example for the actual `changeusername.php` evidence.

## Reference

[Official TryHackMe room page](https://tryhackme.com/room/detectingwebattacks)
