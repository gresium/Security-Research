# FlareVM: Arsenal of Tools

## Room objective
This completed room introduces FlareVM as a Windows environment configured for malware analysis and reverse engineering. It surveys the tool categories and demonstrates how to locate utilities for static analysis, debugging, and network inspection.

## Walkthrough
1. **Prepare the VM.** Confirm the room snapshot, isolation, and sample location. Do not connect unknown samples to the public internet.
2. **Inventory the toolkit.** Locate tools for hashing, strings, PE metadata, disassembly, debugging, memory inspection, and network capture. Group them by the question they answer.
3. **Triage a sample.** Start with hashes, file type, metadata, and strings. Use PE inspection to review imports, sections, and compilation clues.
4. **Choose deeper analysis.** Use a disassembler for static code paths or a debugger/sandbox for controlled runtime behavior. Record environment and breakpoints so results can be reproduced.
5. **Inspect network behavior safely.** Use an isolated network or simulator and capture traffic with the room tools. Do not allow a sample to reach real infrastructure.
6. **Report behavior, not tool names.** Explain evidence, confidence, and limitations. A suspicious import or string is a lead, not proof that the function was executed.

## Safety
Revert snapshots and preserve hashes. The VM includes powerful analysis tools but should remain isolated from sensitive host data.

## Select tools by question
For a suspicious executable, start with hash/file type/metadata/strings. Use PE inspection to understand sections/imports; use disassembly for static control flow; use a debugger or sandbox only for a specific runtime question. Capture network traffic in an isolated lab/simulator. Record tool version and sample hash for each output. Revert snapshots and do not connect the sample to the public internet. Report observed behavior separately from inferred capability.

## Practical analysis workflow

Preserve the original artifact and work on a copy where possible. Record its filename, size, source, and any hash the task asks you to calculate. Before searching content, determine the artifact type and identify the relevant time range, user, host, or process. Use the room's tool to filter for a concrete indicator, then pivot to surrounding records to establish context.

Keep a short evidence table with timestamp, source, observation, and interpretation. Separate facts directly present in the artifact from hypotheses. Correlate independent evidence before attributing an action, and note gaps such as missing logs or clock skew. Do not alter the provided evidence during analysis.
