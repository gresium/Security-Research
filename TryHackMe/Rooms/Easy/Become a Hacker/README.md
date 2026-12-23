# Become a Hacker

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What makes a lab result useful to another analyst?**

## Evidence review

1. State the intended behaviour and identify who is allowed to perform it. Separate a puzzle’s completion condition from the real-world security property it illustrates.
2. Attach a redacted observation to each conclusion. Describe the trusted component that should enforce the rule and the smallest meaningful outcome that would demonstrate the correction.

## Moving from a puzzle to a finding

> **Illustrative evidence** · A training exercise ends with a secret displayed on screen.

1. Replace the visible answer with a private evidence reference. The learning value comes from the condition that exposed the information.
2. State who was expected to see the data and what the application actually displayed. Use the exact role from the lab record.
3. Describe the rule that should have prevented the disclosure and the evidence needed to confirm it now works.

**Interpretation** — A useful note identifies actor, protected resource and decision. If any of those are unknown, narrow the conclusion instead of guessing.

## Assessment

> **Potential impact** · A secret shown in a screenshot can expose lab answers while leaving the underlying issue unexplained.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use evidence references, expected behaviour and a concise explanation of impact instead of publishing secrets. |

## Retest

Ask whether a reader can identify the affected role, protected resource and corrected behaviour without seeing the answer.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed introductory room presents ethical hacking as a structured, authorized process of discovering and explaining weaknesses. It introduces the attacker mindset while emphasizing scope, evidence, and responsible conduct.

## Walkthrough
1. **Define authorization.** Identify the system, permitted methods, time window, and reporting channel. A public target is not automatically authorized.
2. **Understand the engagement.** A security tester asks how a system can fail, but must preserve availability and confidentiality while testing.
3. **Follow a basic methodology.** Reconnaissance gathers context; enumeration identifies services and functionality; validation confirms weaknesses; reporting explains impact and remediation.
4. **Use evidence, not assumptions.** Record commands, timestamps, responses, and the exact condition that supports a finding. A tool's alert is a lead, not proof.
5. **Communicate responsibly.** Share findings with the owner through the agreed process, avoid accessing unrelated data, and stop once the objective is met.
6. **Reflect on defenses.** Each attacker action should map to a control that could prevent, detect, or limit it.

## Takeaway
Ethical hacking is defined by permission and careful scope, not by the tool used. A useful finding is reproducible, minimally intrusive, and paired with a clear fix.

## Professional workflow notes
Before touching a system, write the authorization and scope. Form a question for each tool: what host/service or behavior are you trying to verify? Collect minimal evidence, validate findings manually, and stop once the agreed proof is reached. A public-facing system is not permission to test it. At the end, report impact in plain language, steps to reproduce in the authorized lab, remediation, and residual risk. Preserve timestamps and remove temporary changes if required.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
