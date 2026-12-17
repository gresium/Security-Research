# CAPA: The Basics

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

## Practical analysis workflow

Preserve the original artifact and work on a copy where possible. Record its filename, size, source, and any hash the task asks you to calculate. Before searching content, determine the artifact type and identify the relevant time range, user, host, or process. Use the room's tool to filter for a concrete indicator, then pivot to surrounding records to establish context.

Keep a short evidence table with timestamp, source, observation, and interpretation. Separate facts directly present in the artifact from hypotheses. Correlate independent evidence before attributing an action, and note gaps such as missing logs or clock skew. Do not alter the provided evidence during analysis.
