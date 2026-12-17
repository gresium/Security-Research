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

## A Windows executable has no obvious strings

**Practice scenario** · A static viewer shows very few readable strings despite a large file size.

1. Verify that the static tools opened the same file by comparing its digest. Similar names are insufficient when multiple samples exist.
2. Compare ASCII and UTF-16 strings. Windows programs often store readable text in a representation that an ASCII-only view misses.
3. Review the PE resource sizes, section layout and import summary. Large resources can explain file size independently of executable code.

**How to verify** · Document which view revealed text. Sparse results alone cannot determine whether the file is packed or malicious.

[Back to Easy rooms](../README.md)
