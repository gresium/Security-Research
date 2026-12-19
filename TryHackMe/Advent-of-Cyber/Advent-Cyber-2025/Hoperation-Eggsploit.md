# Day 24 — Hoperation Eggsploit

**Room:** Hoperation Eggsploit  
**Focus:** Exploitation with cURL  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I sent HTTP requests directly with cURL to observe how each endpoint handled the request, body, cookie, and User-Agent. The room used a POST login endpoint, a cookie-based endpoint, a brute-force endpoint, and a User-Agent check.

For the POST route, I sent form-encoded fields with `-X POST -d`. For the cookie task, I saved the response cookie with `-c cookie.txt`, then reused it with `-b cookie.txt`. For the password-list exercise, I used the supplied script and list in the isolated lab; I have not copied the recovered lab password into this public write-up. For the User-Agent route, I set the header with `-A`.

I replaced the target address with the currently assigned room IP rather than relying on a stale address from another session.

## Answers and findings

- - POST request flag: `THM{curl_post_success}`
- - Reused-cookie flag: `THM{session_cookie_master}`
- - User-Agent flag: `THM{user_agent_filter_bypassed}`
- - Recovered lab password omitted.

## What I learned

Exploitation with cURL is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
