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

1. Split the generated sentence into three claims about file existence, execution and user attribution. Assign a source record to each claim.
2. Open the referenced event and inspect its event type. File creation proves a write. A process-start record is needed to support execution.
3. Compare the executable path, device, time and account on any matching process event. A service identity may differ from the interactive user.

**How to verify** · If only creation is documented, report that the file appeared at 14:03. Leave execution and the person responsible unconfirmed.

[Back to Medium rooms](../README.md)
