# Splunk Basics - Did you SIEM?

## Investigation objective
This completed Advent of Cyber investigation uses pre-ingested logs to reconstruct how ransomware reached the Best Festival Company. The work centres on Splunk Search & Reporting, custom field extraction, and building a timeline from two datasets.

## Environment and tools
Use the TryHackMe lab instance, Splunk Search & Reporting, SPL, and the room's indexed events. Wait for the instance to finish booting before treating a gateway error as a task failure.

## Task-by-task workflow

### 1. Confirm the data and time range
Open Search & Reporting, choose **All time**, and run:

```spl
index=main
```

Inspect raw events and confirm both task datasets are present. Keep the selected index and time picker visible in notes: a correct query over the wrong time window returns misleadingly empty results.

### 2. Inspect event structure
Open representative raw events before searching for values. Determine which fields Splunk extracted automatically and which appear only inside the raw message. Note timestamp, host, source, event type, and any unparsed key-value data.

### 3. Extract task-specific fields
Follow the room's custom field extraction procedure against the correct sample event. Test the extraction on more than one record and verify that the field contains the same type of value each time. A field extraction that matches only one event can silently omit evidence.

### 4. Reconstruct attacker activity
Filter by the fields named in each question—such as host, user, source/destination, URI, or event type. Use a bounded time range first; then sort chronologically or summarize with SPL commands such as `stats` or `timechart` after confirming the field names.

### 5. Verify conclusions from raw events
Open the events behind each result and ensure the query did not group unrelated records or mistake a string in the raw message for a parsed field. Answer with the exact requested value and keep the supporting SPL query.

## Evidence log
For each conclusion, retain the SPL query, time range, field extraction, raw event, and resulting answer. This makes the incident sequence reproducible and separates what the logs prove from what is inferred.

## Why the two datasets disagree

**Practice scenario** · A search returns thousands of raw events but only a few contain the extracted client field.

Splunk statistics grouped by a missing field can omit events. Check the dataset totals before relying on extracted values.

**How to verify** · Run `index=main | stats count by sourcetype` and inspect one raw event per type. Compare total rows with count of the extracted field before joining timelines.

[Back to Medium rooms](../README.md)
