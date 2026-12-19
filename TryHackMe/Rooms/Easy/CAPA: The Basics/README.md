# CAPA: The Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What does a CAPA rule match establish?**

## Evidence review

1. Open the supplied static report and locate one capability, its namespace and the matching function location. The top-level category can aggregate several low-level features.
2. Inspect the rule explanation and compare it with existing isolated execution logs. A library routine included in a binary may never execute in the recorded run.

## Room objective
This completed malware-analysis room introduces capa, a tool that identifies capabilities in executable files by matching code features to rules. It helps analysts form hypotheses about behavior without executing the sample.

## Workflow
1. **Handle the sample safely.** Work in the isolated analysis environment. Record filename, size, file type, and cryptographic hash before analysis.
2. **Run capa against the supplied executable** using the room's installed version. Save the output and note whether rules are available or architecture limitations affect results.
3. **Read capability matches.** Group findings by behavior such as process creation, file access, networking, persistence, or cryptography. A capability match indicates code patterns, not proof that behavior executed.
4. **Inspect rule and function context.** Use the accompanying analysis tools or provided disassembly to understand why a rule matched and whether it is relevant.
5. **Correlate with other evidence.** Compare capa results with strings, imports, sandbox behavior, and file metadata. Resolve contradictions rather than treating one output as definitive.
6. **Report carefully.** State observed capabilities, confidence, and limitations. Do not label a file malicious solely because a tool reports suspicious features.

## Defensive use
Capa supports triage and prioritization. Keep signatures and rules current, preserve sample hashes, and never execute an unknown file on a production system.

## Interpret capa results
Record sample SHA-256 and file type, then run capa against the supplied executable. Review matched capabilities by namespace and inspect supporting rule/function information. Group observations (process, file, network, persistence) and distinguish code capability from observed execution. Correlate with strings, imports, sandbox traces, or disassembly. Report tool/rules version and architecture limitations. A capa match is evidence for triage, not a verdict that the file is malicious.

## A capability match without execution

> **Illustrative evidence** · A static report identifies file creation and HTTP communication in a sample.

1. Open the saved CAPA report and select one capability. Record the rule name and matching function address so the finding can be revisited.
2. Inspect the lower-level features behind that rule. Shared library code can satisfy a rule without being used by the main program.
3. Compare each predicted behaviour with existing sandbox events. Match file paths or network destinations rather than relying on the category alone.

**Interpretation** — Mark a matching file event observed. Keep HTTP communication as a possible capability if no corresponding traffic was captured.

## Assessment

> **Potential impact** · Treating static capability as observed behaviour can enlarge an incident scope without evidence.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Track inferred and observed behaviours separately and reference the corresponding rule or event. |

## Retest

Choose one match supported by runtime telemetry and one without it. Each must retain the correct confidence level.

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
