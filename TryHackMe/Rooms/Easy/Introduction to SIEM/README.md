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