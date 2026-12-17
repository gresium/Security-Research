# REMnux: Getting Started

## Room objective
This completed room introduces REMnux, a Linux toolkit environment for malware and document analysis. It familiarizes learners with the workspace and the types of utilities available for static and dynamic investigation.

## Walkthrough
1. **Start the REMnux environment** provided by the room and identify its desktop, terminal, shared folders, and snapshot/reset options.
2. **Inventory the tool categories.** Locate utilities for file identification, strings, hashing, document analysis, network simulation, and malware triage. Use help/man pages to understand safe operation.
3. **Inspect a sample statically.** Calculate a hash, identify file type, extract strings or metadata, and look for indicators without executing the artifact.
4. **Use network-analysis tools in an isolated context.** Where the room demonstrates simulated services, confirm the sample cannot reach the public internet and record the traffic generated.
5. **Practice a repeatable workflow.** Preserve the original, make a working copy, log commands and outputs, and use snapshots to return to a clean state.
6. **Summarize findings.** Separate static indicators from observed runtime behavior, include tool versions, and state what remains unknown.

## Safety
REMnux is an analysis environment, not a guarantee that malware is harmless. Keep samples isolated, disable unintended shared folders/network paths, and never execute unknown files on a host machine.

## Isolated analysis routine
Before handling a sample, confirm VM snapshot, network isolation, and shared-folder settings. Start with hash, file type, metadata, and strings; use document or binary utilities to inspect without execution. If dynamic behavior is required, use the room's simulated network and capture tools, then revert the VM. Record commands and outputs. Do not let a sample resolve or contact real external infrastructure, and never move it to the host system.

## Preparing a static analysis workspace

**Practice scenario** · A sample has a PDF extension but the file identification utility reports a ZIP archive.

Several document formats use ZIP containers. The result alone cannot distinguish a renamed archive from a structured document.

**How to verify** · Record the original SHA-256 and inspect a copy’s member list in the isolated VM. Keep extraction paths separate from the original evidence.

[Back to Easy rooms](../README.md)
