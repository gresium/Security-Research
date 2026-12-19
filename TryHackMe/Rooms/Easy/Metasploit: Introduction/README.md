# Metasploit: Introduction

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What does a completed framework job actually prove?**

## Evidence review

1. Open the exported exercise report. Mark the job ID, component category, start time, termination message and reported outcome. A job can complete after an error.
2. Compare the recorded outcome with independent host evidence for the same period. Separate a tool’s prediction, an attempted action and an observed state change.

## Reading a framework report

> **Illustrative evidence** · An exported lab report lists a module, a target and a completed job.

1. Find the job start and completion times in the exported report. Establish the time window before comparing host records.
2. Read the final result message and any error details. A completed job can finish with a rejected action or an unmet prerequisite.
3. Match the timestamp and host to the independent event log. Only describe a state change when there is evidence for it.

**Interpretation** — When the job ends without an outcome and telemetry is missing, mark the result inconclusive. Avoid interpreting completion as proof of impact.

## Assessment

> **Potential impact** · Treating completion as confirmed impact can overstate a finding and distract from missing evidence.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Require a supporting host or application record before reporting a confirmed effect. |

## Retest

Compare an error result and a confirmed event. The report must distinguish completion from outcome in both.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces Metasploit's console, module types, search, options, payloads, sessions, and the basic exploit workflow. It teaches how to select and configure a module against an authorized lab target.

## Workflow
1. **Start the lab and console.** Confirm the target address and launch `msfconsole`. Keep the target and handler context clear.
2. **Find a module.** Use `search` with a product, vulnerability, or service. Read the module description and references; do not select by name alone.
3. **Inspect before use.** Run `info` and `show options`. Identify required values such as target host, port, payload, and callback address.
4. **Set and verify options.** Configure only values needed for the room. Use `show options` again and check the target address before executing.
5. **Run the lab module.** Execute the room's chosen exploit and observe whether a session opens. A message that an exploit was launched is not proof of access.
6. **Manage sessions.** Use session listing, interact, background, and close operations as instructed. Keep session IDs straight and avoid leaving unnecessary sessions running.
7. **Document the result.** Record module path, options, payload, session type, and verification step.

## Security notes
Metasploit automates known behavior; it does not validate authorization or applicability for you. Confirm scope and prerequisites, use non-destructive modules, and explain the weakness and remediation rather than reporting only a successful session.

## Module decision checklist
Search for the service/vulnerability, read the module description, and verify affected version and target requirements. Use `show options` and `info`; set target host and callback address only as required. Choose a payload compatible with target architecture and network path. Before `run`, review every required value. Afterward, verify a session opened and check the session's user/privilege. A module's “success” message alone is not proof of control.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
