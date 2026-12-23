# Day 17 — Hoperation Save McSkidy

**Room:** Hoperation Save McSkidy  
**Focus:** CyberChef  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I used the browser's developer tools and the room's chat panels to work through five gates. For each gate, I identified the guard name, checked the network request for the challenge question, and used CyberChef to apply the encoding or transformation implied by the response or the page's login logic.

The first two replies used Base64, with the second password encoded twice. The third used XOR with the key `cyberchef` before Base64, so I reversed those operations in the opposite order. The fourth reply was an MD5 hash, which is not reversible; I identified the known password through a hash lookup. For the fifth gate, the network request exposed recipe ID `R3`; I followed that branch and reversed ROT13, Base64, then XOR using `cyberchef`.

I have omitted the individual gate passwords from this public write-up because they are lab-only credentials. The final flag is included.

## Answers and findings

- - Final flag: `THM{M3D13V4L_D3C0D3R_4D3P7}`
- - Intermediate gate passwords omitted as lab-only credentials.

## What I learned

CyberChef is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
