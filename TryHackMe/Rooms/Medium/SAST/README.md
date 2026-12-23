# SAST

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What evidence resolves a static analysis warning?**

## Evidence review

1. Open the source revision associated with the finding. Trace the flagged input through each function boundary and note changes of type or representation. Keep the original line reference with the report.
2. Read the final helper and driver call rather than judging the wrapper name. A fixed statement with separately supplied values behaves differently from text assembled earlier. Identify the exact protection point.

## Following a static finding across functions

> **Illustrative evidence** · A scanner flags a request value passed to a database helper.

1. Open the referenced line and identify the external input variable. Follow its name through function parameters until you reach the database helper.
2. Read the helper implementation. Distinguish a fixed query with a separate parameter collection from text assembled before the driver call.
3. Record the final driver method and binding location. Check a regression test that asserts the statement remains constant as values change.

**Interpretation** — A binding visible at the final call supports safe handling of that value. If the helper implementation is unavailable, keep the finding unresolved.

## Assessment

> **Potential impact** · Closing a finding on the strength of a helper name can leave the true data handling unreviewed.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use a shared typed interface and enforce safe value handling at the final operation. Document justified exclusions narrowly. |

## Retest

Review a regression test that changes data values while the statement structure stays fixed. Recheck the rule on the corrected revision.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room demonstrates static application security testing on source code without running the application. It covers how a scanner flags patterns and how analysts trace each finding to determine whether it is a real issue.

## Workflow
1. **Open the supplied source at the version named by the task.** Confirm language, project root, and scan scope before running the tool.
2. **Run the room's analyzer.** Save command, tool version, ruleset, and output. Understand that static tools match code patterns and data flows; a warning is not automatically exploitable.
3. **Triage each finding.** Read file, line, rule, source, and sink. Trace user-controlled input through transformations and validation to the sensitive operation.
4. **Check context.** Determine whether the code path is reachable, whether safe APIs or authorization checks are present, and whether the input can be attacker-controlled.
5. **Propose a code fix.** Use parameterized database operations, safe output encoding, validated paths, or appropriate access checks depending on the issue.
6. **Verify.** Rerun the scan or inspect the changed data flow and add a regression test for the affected behavior.

## Notes
Report finding, evidence, confidence, impact, and remediation. SAST can find risky code before deployment but cannot prove runtime reachability or inspect every dependency/configuration issue.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
