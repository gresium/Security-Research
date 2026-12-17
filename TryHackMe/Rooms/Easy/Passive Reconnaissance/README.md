# Passive Reconnaissance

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

## Practical analysis workflow

Map the AI feature's inputs, model or retrieval components, tools, and outputs before testing. Identify where untrusted text enters, which permissions the model receives, and what sensitive data or actions are reachable. Use the room's supplied examples to test one failure mode at a time, then document the prompt, system behavior, and impact.

Assess both model behavior and the surrounding application controls. A refusal alone is not a security boundary; enforce authorization in deterministic code, scope tool permissions to the task, validate outputs before execution, and log tool calls. For every finding, state a practical mitigation and a regression test that demonstrates the blocked behavior.
