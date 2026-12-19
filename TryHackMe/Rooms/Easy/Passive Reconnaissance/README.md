# Passive Reconnaissance

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Does an archived name belong to the organisation today?**

## Evidence review

1. Read the supplied historical record and label its creation date, collection date and documented owner. A search result cached this year can contain a much older record.
2. Compare the name with the internal asset register and retirement records. Treat a shared hosting provider as infrastructure context rather than evidence of ownership.

## How old is a public record?

> **Illustrative evidence** · An archived certificate lists a hostname absent from today's approved asset list.

1. Copy the certificate validity interval from the supplied archive. Keep the archive collection date separate because it may be much later.
2. Compare the DNS name with the corresponding row in the historical asset register. Record the owner documented for that period.
3. Check the retirement record and today's inventory. An expired certificate can remain searchable years after decommissioning.

**Interpretation** — Report historical use only. If ownership changed after issuance, explicitly separate the former owner from the current inventory.

## Assessment

> **Potential impact** · Stale ownership claims can put unrelated systems in an assessment or leave retired services assigned to nobody.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Give each external asset a named owner, last-confirmed date and retirement record. |

## Retest

Reconcile one current, one transferred and one retired entry. The report must distinguish all three.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room practices gathering information about a target from public sources without directly probing the target's systems. It covers domain ownership, DNS data, public web records, and search-engine research.

## Tools
WHOIS, `nslookup` or `dig`, search engines, certificate-transparency and internet-record sources referenced by the room. Use only data about the assigned or authorized target.

## Investigation workflow
1. **Define scope.** Record the exact domain and organization. Avoid treating similarly named domains or subsidiaries as automatically in scope.
2. **Review registration information.** Query WHOIS and extract registrar, creation/expiry dates, and nameservers. Privacy redaction is common; missing registrant details are not evidence of wrongdoing.
3. **Inspect DNS.** Query A/AAAA, MX, NS, and TXT records. Record values and TTLs; correlate subdomains or mail providers with other evidence.
4. **Search public sources.** Use targeted search operators and public certificate or indexed-file sources. Keep the query, date, and source so another analyst can reproduce the result.
5. **Correlate findings.** Verify that an IP, subdomain, or technology actually relates to the target. A shared hosting IP or stale page may belong to another customer or old infrastructure.
6. **Produce a scoped inventory.** Separate verified facts, likely leads, and unverified assumptions. Passive discovery does not authorize active scanning.

## Reporting
Include the source and observation date for each finding. Minimize personal data and stop when information is unrelated to the authorized objective.

## Reproducible research record
For each public-data pivot, record exact domain/query, source, date, and result. Start with registration and DNS, then use certificate transparency and indexed public pages for candidate subdomains or technologies. Validate that findings belong to the authorized organization; shared hosting and stale records can mislead. Separate verified facts from leads, and avoid collecting personal information unrelated to the assessment. Passive research can inform later scope but does not authorize active scanning.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
