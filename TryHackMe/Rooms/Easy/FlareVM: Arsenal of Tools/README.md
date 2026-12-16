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