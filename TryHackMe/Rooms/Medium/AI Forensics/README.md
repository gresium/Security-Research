# AI Forensics

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What can the AI-generated incident handover actually prove?**

## Evidence review

1. Split each generated sentence into claims about time, file existence, execution and identity. Link every claim to its original artefact before treating it as established.
2. Open the source record in the room’s evidence view. Where the optional host collection is available, compare the same path and time with process creation events. Record whether the account is a service or a signed-in person.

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

> **Illustrative evidence** · An AI summary says a user launched an executable at 14:03. The cited record only shows file creation.

1. Split the generated sentence into three claims about file existence, execution and user attribution. Assign a source record to each claim.
2. Open the referenced event and inspect its event type. File creation proves a write. A process-start record is needed to support execution.
3. Compare the executable path, device, time and account on any matching process event. A service identity may differ from the interactive user.

**Interpretation** — If only creation is documented, report that the file appeared at 14:03. Leave execution and the person responsible unconfirmed.

## Assessment

> **Potential impact** · A file creation event misreported as user execution can lead to incorrect attribution and premature containment.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Require source references for material claims and mark unsupported conclusions as hypotheses. |

## Retest

Remove the process record from a training example. The revised summary must retain file creation while withdrawing execution and personal attribution.

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
