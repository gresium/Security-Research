# Logs Fundamentals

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

## Practical analysis workflow

Preserve the original artifact and work on a copy where possible. Record its filename, size, source, and any hash the task asks you to calculate. Before searching content, determine the artifact type and identify the relevant time range, user, host, or process. Use the room's tool to filter for a concrete indicator, then pivot to surrounding records to establish context.

Keep a short evidence table with timestamp, source, observation, and interpretation. Separate facts directly present in the artifact from hypotheses. Correlate independent evidence before attributing an action, and note gaps such as missing logs or clock skew. Do not alter the provided evidence during analysis.
