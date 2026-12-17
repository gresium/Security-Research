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

## Practical analysis workflow

Preserve the original artifact and work on a copy where possible. Record its filename, size, source, and any hash the task asks you to calculate. Before searching content, determine the artifact type and identify the relevant time range, user, host, or process. Use the room's tool to filter for a concrete indicator, then pivot to surrounding records to establish context.

Keep a short evidence table with timestamp, source, observation, and interpretation. Separate facts directly present in the artifact from hypotheses. Correlate independent evidence before attributing an action, and note gaps such as missing logs or clock skew. Do not alter the provided evidence during analysis.
