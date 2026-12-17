# AI Forensics

## Investigation objective
This completed SOC investigation uses AI-assisted search to examine host records and validate an incident handover. The central task is to verify every AI-generated statement against the underlying artifacts. The room also offers an optional Velociraptor workflow.

## Tools
Room investigation interface, supplied host records and artifacts, guided “Ask the Artefacts” queries, and optional Velociraptor.

## Walkthrough
1. **Parse the handover.** List claims, hostnames, usernames, event times, and alleged actions. Mark each as unverified until supported by an artifact.
2. **Ask focused questions.** Query the room assistant about one claim at a time—such as a specific user/process/time window—rather than asking for a complete conclusion.
3. **Open cited artifacts.** Verify each response against the actual event or file. Record source, host, timestamp, and field values. If the assistant provides no evidence, treat the claim as unconfirmed.
4. **Build a timeline.** Correlate authentication, process, file, and network artifacts. Check time zones and distinguish event time from collection time.
5. **Use Velociraptor if completing the optional task.** Run only the provided collection/query against the room endpoint, then inspect the artifact result directly.
6. **Write the handover conclusion.** State which claims are supported, contradicted, or unresolved, with artifact references and confidence.

## Forensic takeaway
AI can accelerate search and summarization but may omit context or hallucinate. The underlying artifact—not the assistant's wording—is the evidence.

## Verifying a generated handover

**Practice scenario** · An AI summary says a user launched an executable at 14:03. The cited record only shows file creation.

Creation establishes that a file appeared. Execution requires process evidence, and attribution requires an identity linked to that process.

**How to verify** · Find a process event with matching path, time and user context. If absent, revise the handover to describe file creation and leave execution unresolved.

[Back to Medium rooms](../README.md)
