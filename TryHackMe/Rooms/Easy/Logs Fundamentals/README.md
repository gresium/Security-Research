# Logs Fundamentals

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which timestamp should drive the incident timeline?**

## Evidence review

1. Identify the source clock, timezone, collector receipt time and index time for one event. Keep the raw timestamp until its offset is established.
2. Compare differences across adjacent events. Similar offsets across a host suggest clock skew while many records arriving together can indicate batch forwarding.

## An event appears five minutes late

> **Illustrative evidence** · The source says 09:00 UTC and the SIEM records arrival at 09:05 UTC.

1. Convert both timestamps to UTC and subtract source time from ingestion time. Here the difference is 300 seconds.
2. Repeat for adjacent events from the same host. A constant offset suggests clock skew, while groups arriving together suggest buffering.
3. Compare collector receipt time with final indexing time. This separates transport delay from processing delay.

**Interpretation** — The observed lag is five minutes. Do not move the original event time unless independent evidence establishes a clock correction.

## Assessment

> **Potential impact** · Late records can appear out of sequence or fall outside an alert window.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Synchronise clocks, retain both event and ingestion time and monitor ingestion delay by source. |

## Retest

Use a delayed test event and verify correct timeline placement and one alert within the intended delay tolerance.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room explains why logs are essential to security monitoring and investigations. It introduces event sources, timestamps, fields, severity, and basic analysis of system and web-server records.

## Analysis workflow
1. **Identify the source.** Determine whether a record came from an operating system, application, authentication service, network device, or web server. Each source records different events.
2. **Parse the format.** Separate timestamp, host, user, event ID, action, source IP, status, and message. Note timezone and field consistency.
3. **Build a baseline.** Find normal activity for the relevant user or service before flagging an anomaly. A single failed login may be routine; a burst across accounts may not be.
4. **Filter and correlate.** Search by time range, account, IP, and event type. Correlate authentication with process, network, or application events to reconstruct sequence.
5. **Assess integrity and retention.** Logs should be centrally collected, time-synchronized, access-controlled, retained appropriately, and monitored for gaps or tampering.
6. **Write a defensible conclusion.** Preserve the query and relevant records, explain what they prove, and note what cannot be concluded from missing data.

## Takeaway
Logs are evidence, not a complete record of reality. Absence of a log event does not prove an action did not occur if collection, retention, or coverage is incomplete.

## Build an event timeline
Choose a narrow initial time range around the alert, then expand it to identify precursor and follow-up events. Normalize timezone and distinguish event time from log-ingest time. Correlate by host, account, IP, process, and event ID; verify that identifiers refer to the same system. Preserve the query and raw records. Check retention, source coverage, and parser quality before concluding that an event is absent.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
