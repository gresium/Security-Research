# Splunk Basics - Did you SIEM?

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why do the two Splunk datasets tell different stories?**

## Evidence review

1. In Search & Reporting select the room’s time range and run `index=main`. Open one raw event from each dataset. Compare source, sourcetype, host and _time. A field appearing in raw text is not necessarily available as a searchable field.
2. In the event actions choose Extract Fields if a required field is missing. Select the appropriate source format, highlight the value and preview matches on several events. Inspect one missing and one populated example before aggregating. Use event time to order the Best Festival Company timeline.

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

> **Illustrative evidence** · A search returns thousands of raw events but only a few contain the extracted client field.

1. In Splunk select the exercise time range and run `index=main | stats count AS total BY sourcetype`. Record both totals before adding a field filter.
2. Inspect a raw event in each source. Substitute the actual extracted field name for client in `index=main | stats count AS total count(client) AS populated BY sourcetype`. The second count excludes missing values.
3. Run `index=main | where isnull(client) | table _time sourcetype _raw` with the same substitution. Compare delimiters and key names on missing rows.

**Interpretation** — If 120 of 150 rows have a client, coverage is 80%. A different source format may need a separate extraction. Keep unrelated event types out of the denominator.

## Assessment

> **Potential impact** · An extraction matching only one source can remove key activity from a timeline and misidentify the first affected host.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Scope field extractions to the correct format. Measure field coverage before correlating distinct datasets. |

## Retest

Compare raw event counts with populated field counts for each relevant source. Verify that a known event remains present after each filtering stage.

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
