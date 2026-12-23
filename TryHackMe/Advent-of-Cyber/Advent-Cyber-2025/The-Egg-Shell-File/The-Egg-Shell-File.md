# Day 18 — The Egg Shell File

**Room:** The Egg Shell File  
**Focus:** Obfuscation  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I opened the supplied script as text and followed the values used for the C2 URL and API key. I copied the encoded URL into CyberChef and applied **From Base64**, then replaced the obfuscated value in the script with the decoded URL and ran the script in the room.

For the second stage, I copied the API key into CyberChef, applied XOR using hexadecimal key `37`, then converted the output to hexadecimal. I put that transformed value back into the script and reran the lab sample. I treated each stage as a reversible transformation: identify what the code does, reverse the operation to inspect a value, and apply the expected transformation where the room required an obfuscated input.

## Answers and findings

- - First flag: `THM{C2_De0bfuscation_29838}`
- - Second flag: `THM{API_Obfusc4tion_ftw_0283}`

## What I learned

Obfuscation is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
