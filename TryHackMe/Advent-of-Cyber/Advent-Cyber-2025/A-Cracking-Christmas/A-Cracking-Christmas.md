# Day 9 — A Cracking Christmas

**Room:** A Cracking Christmas  
**Focus:** Password security  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I worked with the room's encrypted PDF and ZIP samples. For the PDF, I used `pdfcrack` with the supplied RockYou wordlist:

```bash
pdfcrack -f flag.pdf -w /usr/share/wordlists/rockyou.txt
```

After the tool found a matching password, I opened the PDF inside the lab and read the flag. For the ZIP, `fcrackzip` was unavailable, so I converted the archive into a John-compatible hash and tried the same wordlist:

```bash
zip2john flag.zip > ziphash.txt
john --wordlist=/usr/share/wordlists/rockyou.txt ziphash.txt
```

I used the recovered lab password to extract the archive and read the second flag. The exercise demonstrated that encryption does not make a weak password resistant to offline guessing. I have not reproduced the recovered passwords in this public write-up.

## Answers and findings

- - PDF flag: `THM{Cr4ck1ng_PDFs_1s_34$y}`
- - ZIP flag: `THM{Cr4ck1n6_z1p$_1s_34$yyyy}`
- - Recovered lab passwords intentionally omitted.

## What I learned

Password security is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
