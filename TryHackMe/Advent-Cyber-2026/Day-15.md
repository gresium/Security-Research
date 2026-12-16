# Day 15 — Who Turned Out the Lights?

- **Status:** Completed
- **Focus:** Network traffic analysis

## Lab notes

Used Wireshark filters and Follow HTTP Stream to inspect requests, responses, headers, and captured traffic. The capture included an HTTP Basic Authorization header and a later check-in response.

## Key takeaway

HTTP captures can expose credentials and attacker actions; inspect both request headers and response data. Base64-encoded Basic credentials are encoding, not encryption. Credential values are omitted from this public note.

## Findings

- Attacker User-Agent: `GET-Bandits/1.0`
- Power-control request: `POST /admin/blackout`
- Flag: `THM{gr1d_g03s_d4rk_1n_w4r3v1ll3}`
