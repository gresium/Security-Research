# IDS Fundamentals

## Room objective
This completed room introduces intrusion detection systems, their data sources, signatures, anomalies, alerts, and the distinction between detection and prevention.

## Walkthrough
1. **Identify the sensor.** Determine whether the IDS observes network packets, host events, or logs. Placement affects visibility and blind spots.
2. **Understand detection logic.** Signature rules look for known patterns; anomaly-based detection flags deviations from a baseline. Each can generate false positives or miss novel behavior.
3. **Review an alert.** Examine timestamp, source/destination, protocol, rule name, severity, and packet or host context. An alert is a lead, not a confirmed incident.
4. **Validate evidence.** Correlate with endpoint, authentication, DNS, or application logs. Check whether the traffic completed an action or was only attempted.
5. **Tune carefully.** Suppress only well-understood benign activity and preserve detection coverage. Document rule changes and monitor for missed events.
6. **Compare IDS and IPS.** IDS primarily detects and alerts; IPS can block inline and therefore carries availability risk if misconfigured.

## Response
Record alert evidence, confidence, impact, and next investigative step. Effective detection depends on sensor coverage, time synchronization, and analyst validation.

## Alert triage procedure
Start with rule name, sensor location, timestamp, source/destination, protocol, severity, and evidence packet/event. Check whether the sensor saw an attempted connection or a completed action. Correlate with endpoint and authentication logs, then classify true positive, false positive, or inconclusive. Document why. Tune signatures only after confirming benign patterns, and preserve coverage for similar malicious behavior. IDS alerts are leads; validate impact before escalating.

## Practical analysis workflow

Preserve the original artifact and work on a copy where possible. Record its filename, size, source, and any hash the task asks you to calculate. Before searching content, determine the artifact type and identify the relevant time range, user, host, or process. Use the room's tool to filter for a concrete indicator, then pivot to surrounding records to establish context.

Keep a short evidence table with timestamp, source, observation, and interpretation. Separate facts directly present in the artifact from hypotheses. Correlate independent evidence before attributing an action, and note gaps such as missing logs or clock skew. Do not alter the provided evidence during analysis.
