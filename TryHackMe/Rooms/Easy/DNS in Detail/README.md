# DNS in Detail

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why do two DNS clients receive different addresses?**

## Evidence review

1. In the supplied trace apply `dns.flags.response == 1`. Record question name, type, resolver and transaction ID. Compare A with A and AAAA with AAAA.
2. Follow aliases to the final address and note each remaining TTL. Compare the resolver and network view of both clients. Internal and public DNS can intentionally disagree.

## A name resolves differently on two devices

> **Illustrative evidence** · Two devices disagree after an address change. shop.example CNAME edge.example TTL 300 · edge.example A 192.0.2.7 TTL 60

1. In the saved DNS reply expand Queries and note the requested name and type. This gives the starting point for following aliases.
2. Expand Answers. Follow the CNAME target to the A record whose owner matches it. The alias points to another name rather than an IP address.
3. Write down both TTLs. After 70 seconds the cached address may require a refresh even when the alias remains valid.

**Interpretation** — The example address is 192.0.2.7. If an answer contains only a CNAME, look for a subsequent lookup instead of treating the alias as an address. Compare both devices’ resolvers and remaining TTLs before treating the difference as an error.

## Assessment

> **Potential impact** · Clients can remain on an obsolete destination during a service migration.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Prepare TTL changes before cutover and maintain the previous service until relevant caches expire. |

## Retest

Compare the same record type after expiry and document deliberate split-DNS differences.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room explains how DNS translates names into records and how resolvers, authoritative servers, and caching work together. It introduces common record types and the commands used to inspect them.

## Lookup workflow
1. **Separate the DNS actors.** A stub resolver asks a recursive resolver; the recursive resolver may query root, TLD, and authoritative servers. The authoritative response is the source for a zone's records.
2. **Query a name:** use `nslookup NAME` or `dig NAME`. Read the answer section, TTL, record type, and responding server. If using `dig`, request a specific type such as `dig example.com MX`.
3. **Interpret common records:** A maps a name to IPv4; AAAA to IPv6; CNAME aliases a name; MX identifies mail exchangers; NS identifies authoritative servers; TXT stores text used for verification and email policy; PTR supports reverse lookups.
4. **Understand delegation.** NS and glue information guide a resolver to the correct zone. A CNAME can point elsewhere but has constraints when combined with other records at the same name.
5. **Use reverse DNS carefully.** PTR records can provide a hostname for an address, but they are not proof of ownership or identity.
6. **Consider caching.** TTL controls how long resolvers may cache a record. A recent DNS change may not appear everywhere immediately.

## Security notes
DNS results can support reconnaissance, email configuration review, and service discovery. Validate important conclusions against authoritative data and other evidence. Misconfigured records can expose forgotten services, while TXT records and DNSSEC behavior should be interpreted in their specific context.

## Query examples
Use `nslookup example.com` for a basic resolver query and `dig example.com A` or `dig example.com MX` for a specific record type. Read the answer section separately from the authority/additional sections. For a CNAME, follow the alias to its target and then inspect the target's address records. A TXT answer may contain SPF or domain-verification data; do not treat every TXT value as executable or trusted. For reverse lookup, query a PTR record but verify the hostname independently. Save resolver and TTL information, because cached answers can differ from the authoritative zone after a recent change.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
