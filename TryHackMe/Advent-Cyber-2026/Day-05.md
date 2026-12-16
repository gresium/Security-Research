# Day 05 — Open House

**Room:** Open-source intelligence (OSINT)  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I traced information that had been left publicly accessible and saw how separate details can be combined into a convincing phishing profile.

## Investigation path

I started with the public Gazette site and looked at its staff information. A public staff page can reveal names, roles, and email patterns without any system being breached.

Next, I checked `robots.txt`. It gives search engines guidance about paths to avoid indexing; it is public and does not restrict a visitor from opening those paths. I used the path listed there to find an unlinked page and its annual report.

I then inspected the downloaded PDF's metadata with:

```bash
exiftool Downloads/WarevilleGazetteAnnualReport2025.pdf
```

Metadata can expose details such as the document's author or the software used to create it. The room then connected a discovered username to other public information. Reusing a handle across sites can make that pivot possible.

## What I took away

OSINT does not require breaking into anything. A staff page, an unlinked path, document metadata, and a reused username can each look harmless on their own. Together, they can give an attacker enough context to make a targeted message believable.

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
