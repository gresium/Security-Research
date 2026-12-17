# Logging for SOC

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

## Which address belongs to the client?

**Practice scenario** · An application logs the reverse proxy address for every request.

The direct peer is the proxy. A forwarded client value is reliable only when trusted infrastructure controls how it is set.

**How to verify** · Correlate an application request ID with the proxy access log. Keep the direct peer and verified original client in distinct fields.

[Back to Easy rooms](../README.md)
