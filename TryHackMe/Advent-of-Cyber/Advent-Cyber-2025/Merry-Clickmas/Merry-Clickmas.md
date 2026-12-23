# Day 2 — Merry Clickmas

**Room:** Merry Clickmas  
**Focus:** Phishing  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

The lab asked me to send a controlled phishing simulation to the supplied training mailbox. I first started the room's provided mail/web server, then used SEToolkit's Social-Engineering Attacks → Mass Mailer Attack → single-recipient email → one-time template options. I composed a message about shipping schedule changes, linked to the lab-hosted page, and sent it to the lab recipient using the room's supplied SMTP settings.

After the training mailbox received the message, I opened the link from the lab and observed what information the victim submitted. I then used the captured lab result to sign in to the factory mailbox and read the delivery email. That second step showed why password reuse matters: a credential harvested on one portal may work on another.

## Answers and findings

- - The mailbox contained a delivery quantity of `1984000` toys.
- - The simulation's harvested password is a lab-only credential and is intentionally not copied into this public write-up.

## What I learned

Phishing is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
