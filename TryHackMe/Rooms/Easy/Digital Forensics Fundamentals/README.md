# Digital Forensics Fundamentals

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which file timestamp belongs to the original event?**

## Evidence review

1. Start with the acquisition record and note device identity, collection method, timezone and digest. Analyse a verified working copy while retaining the untouched original.
2. Identify what each timestamp means on its filesystem. Compare content modification, destination creation and transfer events. Metadata can change independently of file content.

## A timestamp appears out of order

> **Illustrative evidence** · A copied document has a creation time later than its modification time.

1. Record the original and copied file paths, filesystem types and timezones. Different tools may display local time or UTC.
2. Compare content hashes before interpreting the times. Matching bytes support a copy explanation even if metadata differs.
3. Place source modification, copy operation and destination creation on one timeline. Check whether the copying tool preserves modification time.

**Interpretation** — A copy made today can legitimately retain yesterday’s modification time. Without source metadata, leave the copy history provisional.

## Assessment

> **Potential impact** · A mistaken time interpretation can place an irrelevant user or device at the centre of an investigation.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Record timestamp semantics and preserve original time values alongside normalised UTC values. |

## Retest

Reconstruct a documented copy operation and check that the timeline distinguishes creation of the destination from earlier editing.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
