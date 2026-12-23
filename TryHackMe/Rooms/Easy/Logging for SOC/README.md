# Logging for SOC

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which IP address represents the original client?**

## Evidence review

1. Take one request reference from the application log. Match it to the proxy access event. Compare time, path and status to guard against incorrect correlation.
2. Read the application’s network peer separately from forwarded headers. Check how the trusted proxy removes or replaces incoming values before relying on any claimed origin.

## Which address belongs to the client?

> **Illustrative evidence** · An application logs the reverse proxy address for every request.

1. Match one application event to the reverse proxy log by request ID. Timestamp alone can join two simultaneous visitors incorrectly.
2. Compare the application’s direct peer with the proxy’s recorded client address. Each field describes a different network hop.
3. Read the trusted proxy configuration to determine which forwarded fields the gateway overwrites. Client-supplied values can otherwise survive unchanged.

**Interpretation** — Keep the peer and verified origin in separate columns. If the trust configuration is unavailable, label the forwarded address unverified.

## Assessment

> **Potential impact** · Incorrect attribution can cause responders to block a shared gateway or trust a fabricated address.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Keep the direct peer and validated original client in separate fields and document trusted intermediaries. |

## Retest

Compare approved proxy and direct-connection fixtures. Only trusted paths should populate the verified client field.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room focuses on which logs security analysts need, how to collect them, and how to correlate events during an investigation. It connects log coverage with detection and response quality.

## Workflow
1. **Map telemetry to questions.** Authentication logs answer who signed in; process logs show execution; DNS/proxy/firewall logs show connections; application logs show user actions.
2. **Check log quality.** Verify timestamp/time zone, host identity, user fields, event IDs, and retention. A malformed parser can make valid searches return nothing.
3. **Search by time and entity.** Start with the alert time and affected user/host, then expand the window. Use a unique identifier where possible to avoid mixing similar accounts.
4. **Correlate sources.** Build a timeline across endpoint, identity, network, and application logs. Check clock skew and distinguish event time from ingestion time.
5. **Look for collection gaps.** Missing logs may indicate configuration gaps, retention expiry, or tampering. Do not interpret silence as proof of no activity.
6. **Improve the detection.** Identify the data source and fields needed to reproduce the alert, then recommend collection and retention improvements.

## Evidence
Save the exact query, time range, source, and matching records. Redact secrets and follow data-retention policy.

## Coverage and correlation
Map each investigation question to a data source: identity logs for sign-ins, endpoint logs for process execution, DNS/proxy/firewall for network activity, and application logs for user actions. Verify timestamps, host identity, retention, and parser fields before querying. Correlate events into a timeline and note missing sources. Store query, time range, and event IDs so another analyst can reproduce the result. Log gaps are uncertainty, not proof of no activity.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
