# Become a Hacker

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

## Moving from a puzzle to a finding

**Practice scenario** · A training exercise ends with a secret displayed on screen.

The secret establishes task completion. A useful report explains which boundary failed and who could be affected.

**How to verify** · Write one sentence each for expected behaviour, observed behaviour and consequence. Replace the secret with a redacted evidence reference.

[Back to Easy rooms](../README.md)
