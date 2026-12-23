# Day 21 — Malhare.exe

**Room:** Malhare.exe  
**Focus:** Malware analysis  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I inspected `survey.hta` as text in the AttackBox rather than opening it as a normal user would. I read the HTA title, then searched the VBScript for the function that fetched survey questions and followed the URL it contacted. Comparing that domain with the legitimate company spelling revealed the typosquatting character.

I counted the embedded survey questions and read the lure text for the promised trip. I then traced the host-enumeration function to see which local properties it collected and where it sent them. The request placed those values in the URL, so the method was GET. I also followed the question-download function to the line that passed the returned content to PowerShell.

The remote payload was unavailable, so I downloaded the room's preserved `blob.txt`, identified Base64, decoded it, and inspected the script's next transformation. ROT13 revealed the flag. I did not run the suspicious payload outside the isolated lab.

## Answers and findings

- - HTA title: Best Festival Company Developer Survey
- - Fetch function: `getQuestions`
- - Typosquatted domain: `survey.bestfestiivalcompany.com`
- - Extra character: `i`
- - Survey questions: 4
- - Promised destination: South Pole
- - Exfiltrated properties: `ComputerName,UserName`
- - Exfiltration endpoint: `/details`
- - HTTP method: GET
- - Obfuscation layers: Base64, then ROT13
- - Flag: `THM{Malware.Analysed}`

## What I learned

Malware analysis is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
