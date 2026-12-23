# Secure Network Architecture

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why do logins fail after otherwise successful segmentation?**

## Evidence review

1. Start with the timestamp of a failed sign-in. Mark the last completed stage and identify the next expected dependency. A working database connection says little about name resolution or identity services.
2. Compare denied flows with the architecture’s DNS, identity and time dependencies. Record source zone, destination service, protocol and direction. Include only dependencies confirmed by application evidence.

## A hidden dependency in segmentation

> **Illustrative evidence** · A web tier can contact its database after segmentation but logins fail.

1. Start with a failed login timestamp and request ID. Identify the last successful step before the error so unrelated blocked traffic does not dominate the review.
2. Compare the expected identity, DNS and time-service dependencies with the denied-flow records. Map each match to a source zone, destination and protocol.
3. Model the narrow required permission and review two outcomes together, a working login and continued denial of unrelated cross-zone traffic.

**Interpretation** — If name resolution fails before an identity connection starts, fix the DNS dependency first. A working database path cannot prove that authentication dependencies are reachable.

## Assessment

> **Potential impact** · A design focused on primary data flows can disrupt essential supporting services or encourage a broad emergency exception.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Maintain a dependency matrix with owners and permit only the required service relationships. |

## Retest

Check an ordinary login, a database operation and an unrelated prohibited cross-zone flow. The first two should work while isolation remains intact.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed architecture room uses network diagrams and scenarios to place segmentation and protective controls around users, services, data, and management systems. It focuses on limiting lateral movement while preserving required communications.

## Design workflow
1. **Inventory components and data.** Label users, internet-facing services, internal applications, databases, administrative systems, and external dependencies.
2. **Draw trust zones.** Separate public, user, server, management, and sensitive-data networks. Mark every crossing as a trust boundary.
3. **Define required flows.** For each connection, specify source, destination, protocol/port, business purpose, and owner. Deny unneeded paths by default.
4. **Place controls.** Use firewalls/ACLs at zone boundaries, a DMZ for exposed services, VPN or jump hosts for administration, and IDS/IPS/logging where they provide visibility.
5. **Limit management access.** Keep device and server administration separate from user traffic; require strong authentication and restrict source networks.
6. **Check resilience.** Avoid a single control whose failure removes all availability; provide monitored redundancy and tested recovery.
7. **Validate the design.** Walk an allowed and a prohibited traffic path through the diagram and confirm each rule. Explain how the layout constrains compromise.

## Output
Capture the revised topology, allowed-flow matrix, assumptions, and residual risk. Segmentation reduces blast radius but does not replace endpoint hardening or identity controls.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
