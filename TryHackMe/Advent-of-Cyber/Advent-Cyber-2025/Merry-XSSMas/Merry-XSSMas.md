# Day 11 — Merry XSSMas

**Room:** Merry XSSMas  
**Focus:** Cross-site scripting  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I checked how the gift-site search field rendered input, then used a harmless alert payload to confirm whether the text was being interpreted as HTML/JavaScript:

```html
<script>alert('Reflected Meow Meow')</script>
```

For reflected XSS, I placed the payload in the search query and observed the result in the response page. The flag was encoded in the room's response data and displayed by the proof-of-concept. For stored XSS, I submitted the room's comment payload and then viewed the page that rendered the stored comment. The room reported the stored flag after the payload ran.

The difference is where the payload lives: reflected input returns in the immediate response; stored input is saved by the application and affects later visitors. Both are prevented by context-aware output encoding and safe handling of user-supplied content.

## Answers and findings

- - XSS requiring persistence in the backend: Stored
- - Reflected XSS flag: `THM{Evil_Bunny}`
- - Stored XSS flag: `THM{Evil_Stored_Egg}`

## What I learned

Cross-site scripting is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
