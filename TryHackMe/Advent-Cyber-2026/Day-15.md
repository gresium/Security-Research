# Day 15 — Who Turned Out the Lights?

**Room:** Network traffic analysis with Wireshark  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I analysed two captures: a training capture to learn Wireshark and an incident capture to trace the GET Bandits' requests and the blackout.

## Training capture

I applied the `http` display filter, then inspected the packet list. **Source** shows where a packet came from; **Destination** shows where it was sent. To read a whole exchange rather than one packet, I selected a request and used **Follow → HTTP Stream**.

The training stream showed the page title and two login attempts. The first was rejected; the accepted request included an HTTP Basic Authorization header. Wireshark decoded the Base64 value into the training credentials. I have not copied those credential values into this public write-up.

Base64 is encoding, not encryption. Anyone who can inspect unencrypted HTTP traffic can decode a value sent that way.

## Blackout capture

I switched to `blackout.pcapng` and filtered HTTP traffic. The attacker's requests used the User-Agent `GET-Bandits/1.0`. The first `GET /admin` request was not the power-control action, so I followed the relevant later POST stream and inspected its request line and body. The request targeted:

```text
POST /admin/blackout
```

The successful request also carried a Basic Authorization header. I kept the captured credential value out of this public write-up.

The final flag was in the response to the later check-in request. I filtered for `http.request.uri contains "checkin"`, selected `GET /checkin?id=6`, and followed its HTTP stream to read the response body.

## What I took away

A packet list helps locate the conversation; Follow HTTP Stream reveals the full request and response. I need to distinguish an initial page request from the later action, and inspect both headers and body. Plain HTTP can expose credentials and attacker activity.

## Flag

`THM{gr1d_g03s_d4rk_1n_w4r3v1ll3}`

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
