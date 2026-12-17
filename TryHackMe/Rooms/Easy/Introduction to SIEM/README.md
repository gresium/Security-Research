# Introduction to SIEM

## Room objective
This completed room introduces a Security Information and Event Management platform and how it collects, normalizes, correlates, and alerts on telemetry from multiple sources.

## Walkthrough
1. **Identify data sources.** Review which endpoints, applications, and network devices send logs and what fields each source contributes.
2. **Understand ingestion and parsing.** Follow how raw events are collected, timestamped, parsed, and mapped into searchable fields. Incorrect time zones or parsing can invalidate a search.
3. **Search a time-bounded window.** Use the room's SIEM interface and query language to filter by host, user, event type, or source IP. Start broad enough to find the event, then narrow.
4. **Correlate events.** Connect authentication, process, network, and application records into a timeline. Confirm that field values refer to the same entity and time basis.
5. **Review alerts.** Identify rule logic, severity, evidence, and expected response. Validate whether an alert is true positive, false positive, or needs more information.
6. **Build a useful detection.** Define the suspicious behavior, required data, threshold, suppression, and response action. Avoid a rule that alerts on normal activity without context.
7. **Consider limitations.** Missing telemetry, retention gaps, and unmonitored assets create blind spots.

## Takeaway
A SIEM centralizes evidence and supports detection; it does not automatically understand every event. Good data quality and analyst validation are essential.

## Search and detection notes
Check data source and field extraction before writing a query. Use a bounded time range, filter by host/user/event, then expand only if necessary. Open raw events to confirm parsed values and timezone. For a detection, define the behavior, required fields, threshold, expected false positives, and response. Validate the rule against both suspicious and normal events. Missing data or parser errors can create false negatives, so include data coverage in conclusions.

## Why an alert missed events

**Practice scenario** · A scheduled search runs at 10:05 for the previous five minutes. An event from 10:03 arrives at 10:07.

1. Draw the first event-time window from 10:00 inclusive to 10:05 exclusive. Place the 10:03 event inside it and its arrival at 10:07 outside it.
2. Draw the next window from 10:05 to 10:10. The event is now stored but its original timestamp falls before the new window.
3. Model a ten-minute lookback at 10:10 and deduplicate by stable event ID. Compare the number of alerts with the number of unique events.

**How to verify** · The delayed event should now appear once. If it fires twice, check whether the deduplication key changes between scheduled runs.

[Back to Easy rooms](../README.md)
