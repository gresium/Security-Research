# Day 05 — Open House

**Room:** Open-source intelligence (OSINT)  
**Status:** Completed

---

## Objective

I followed public information about the Wareville Gazette and saw how an attacker could combine ordinary public details to make a targeted phishing message more convincing.

## 1. Start with the public website

I reviewed the Gazette's public staff information. A staff page can expose names, job roles, and possible email-address patterns without an attacker accessing an internal system. I treated it as a source of leads, not as proof of anything by itself.

## 2. Check the site's published paths

I opened the site's `robots.txt`. This file gives crawlers guidance about which paths they should avoid indexing. It does not act as a password or block a visitor from requesting a listed path.

I followed the path relevant to the room and located the annual report. That is the difference between a path being unlinked and a path being protected: an unlinked resource can still be publicly reachable.

## 3. Inspect the report metadata

After downloading the PDF, I checked its metadata:

```bash
exiftool Downloads/WarevilleGazetteAnnualReport2025.pdf
```

I used the metadata output to inspect information embedded in the document, such as its author or the software that created it. This information can help an investigator build context, although a metadata field should not automatically be treated as verified identity.

## 4. Connect the public clues

The room then used a discovered username as a pivot to other public information. Reusing the same handle on multiple sites can make accounts easier to connect. I followed the room's evidence from the public page, to the exposed path and document, and then to the reused username.

## What I learned

OSINT uses information that is already public. A staff listing, an unlinked document, its metadata, and a reused username can each seem minor; together, they can provide enough context for a targeted social-engineering attempt.

---

<div align="center">

**Author / Gresa Hisa**

</div>
