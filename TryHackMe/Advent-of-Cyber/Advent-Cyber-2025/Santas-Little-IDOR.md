# Day 5 — Santa's Little IDOR

**Room:** Santa's Little IDOR  
**Focus:** IDOR  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

After logging into the training portal, I inspected the account request in the browser's developer tools and found the `view_accounts` object reference. The application tied that value to the session but did not properly enforce that the signed-in user was allowed to view each requested account.

I used Burp Suite to capture the account request and send it to Intruder. I marked the user ID as the payload position and configured a sequential numeric list from 0 to 20. After running the request set, I compared response codes and lengths: invalid IDs returned not-found responses, while valid accounts returned account data. The longest relevant response contained the parent with ten children, which identified the requested user ID.

The issue is horizontal privilege escalation: the account can access another user's record at the same privilege level. The server must authorize each object request; hiding or encoding an ID does not fix the problem.

## Answers and findings

- - IDOR means: Insecure Direct Object Reference
- - Common escalation direction: horizontal
- - Parent account with ten children: user ID `15`
- - Optional child-ID and voucher bonus answers were not recorded in my available evidence.

## What I learned

IDOR is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
