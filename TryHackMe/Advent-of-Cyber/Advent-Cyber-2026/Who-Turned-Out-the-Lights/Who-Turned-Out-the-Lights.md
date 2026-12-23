# Day 15 — Who Turned Out the Lights?

**Room:** Network traffic analysis with Wireshark  
**Status:** Completed

---

## Objective

I used Wireshark to inspect a training capture, then traced the GET Bandits' HTTP traffic in `blackout.pcapng`. I needed to distinguish normal page requests from the request that triggered the blackout and locate the flag in a later response.

## 1. Learn the packet list using the training capture

I opened `training.pcapng` in Wireshark and entered this display filter:

```text
http.request.uri == "/login"
```

The filter narrowed the packet list to HTTP requests for the login path. I used the packet-list columns to identify the conversation:

- **Source** is the computer that sent the packet.
- **Destination** is the computer that received it.
- **Info** summarises the HTTP request or response.

To see a full exchange, I selected a request and chose **Follow → HTTP Stream**. The stream showed the request and its response together. In the training example, one login attempt was rejected and the next was accepted. The accepted request used an HTTP Basic Authorization header.

The header's Base64 value is encoding, not encryption. Wireshark can decode it because Base64 does not hide the original value. I have left the training credential values out of this public write-up.

## 2. Find the attacker's traffic in the blackout capture

I opened `blackout.pcapng` and filtered for HTTP traffic. I inspected the **User-Agent** request header and found the attacker's identifier:

```text
GET-Bandits/1.0
```

Then I filtered for the initial admin-path request and inspected the request details. A `GET /admin` only requested a page; it was not itself the power-control action.

## 3. Follow the request that caused the blackout

I inspected the later request and followed its HTTP stream. The request line showed:

```text
POST /admin/blackout
```

I checked both the request headers and body in the stream because the path alone does not show all the submitted data. The request used Basic Authorization; I have not copied the captured credential value into this public write-up.

## 4. Retrieve the flag from the check-in response

I filtered the capture for check-in requests:

```text
http.request.uri contains "checkin"
```

The packet list showed several requests with different `id` values. I selected the relevant later request, `GET /checkin?id=6`, and chose **Follow → HTTP Stream**. I read the response body in the stream, where the room returned the flag.

## What I learned

The packet list helps me find a request; Follow HTTP Stream helps me understand the whole exchange. I need to tell a page request apart from an action request, inspect headers and body, and check the response that follows.

## Flag

`THM{gr1d_g03s_d4rk_1n_w4r3v1ll3}`

---

<div align="center">

**Author | Gresa Hisa**

</div>
