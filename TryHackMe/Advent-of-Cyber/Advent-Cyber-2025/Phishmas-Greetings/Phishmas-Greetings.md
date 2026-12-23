# Day 12 — Phishmas Greetings

**Room:** Phishmas Greetings  
**Focus:** Phishing analysis  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I reviewed six supplied emails one by one and classified them from their indicators instead of trusting the display name. I checked the actual sender and domain, the message's requested action, whether an attachment or link was expected, and whether the message used urgency or impersonation.

The first message imitated a payment invoice and pressured the recipient. Another used an attachment while appearing to come from the company. Other messages impersonated staff, used an external lookalike sender, promoted unrelated services, or used a punycode lookalike domain. I used the room's classification control on each email and recorded the flag returned for that decision.

The main habit was to treat sender identity, URLs, attachments, and the message's purpose as separate evidence points, then correlate them before deciding whether to report or trust the email.

## Answers and findings

- - Email 1: `THM{yougotnumber1-keep-it-going}`
- - Email 2: `THM{nmumber2-was-not-tha-thard!}`
- - Email 3: `THM{Impersonation-is-areal-thing-keepIt}`
- - Email 4: `THM{Get-back-SOC-mas!!}`
- - Email 5: `THM{It-was-just-a-sp4m!!}`
- - Email 6: `THM{number6-is-the-last-one!-DX!}`

## What I learned

Phishing analysis is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
