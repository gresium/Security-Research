# Digital Forensics Fundamentals

## Room objective
This completed room introduces the forensic process: preserving evidence, analyzing artifacts, reconstructing events, and reporting findings with integrity. It distinguishes a forensic copy from the original evidence.

## Workflow
1. **Define scope and authority.** Identify the device, data sources, questions, and permitted collection. Maintain a record of who handled evidence and when.
2. **Preserve evidence.** Avoid modifying the original system. Acquire a forensic image or copy using the procedure in the room and calculate a cryptographic hash before and after transfer.
3. **Analyze a working copy.** Use the room's tools to inspect filesystem metadata, timestamps, browser or system artifacts, and deleted/hidden data where relevant.
4. **Build a timeline.** Normalize timestamps and time zones, correlate events across sources, and distinguish file creation, modification, access, and log time.
5. **Validate findings.** Corroborate an artifact with a second source when possible. Record tool version, command, and limitations.
6. **Report clearly.** State question, method, findings, supporting artifacts, chain of custody, assumptions, and confidence. Separate fact from interpretation.

## Forensic principle
Evidence integrity and repeatability matter as much as the technical result. Hashes support integrity checks but do not prove who created a file or what it means.

## Evidence handling detail
Record acquisition source, examiner, timestamp, and tool/version. Hash the original and forensic copy and verify they match before analysis. Work on a copy, preserve metadata, and normalize time zones when building a timeline. For each conclusion, cite an artifact and explain alternative interpretations. A hash proves that bytes match a prior value; it does not prove authorship or intent. Include chain-of-custody notes and state limitations such as missing logs or unallocated space not examined.

## Practical analysis workflow

Preserve the original artifact and work on a copy where possible. Record its filename, size, source, and any hash the task asks you to calculate. Before searching content, determine the artifact type and identify the relevant time range, user, host, or process. Use the room's tool to filter for a concrete indicator, then pivot to surrounding records to establish context.

Keep a short evidence table with timestamp, source, observation, and interpretation. Separate facts directly present in the artifact from hypotheses. Correlate independent evidence before attributing an action, and note gaps such as missing logs or clock skew. Do not alter the provided evidence during analysis.
