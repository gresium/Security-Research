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

## Practical analysis workflow

Treat each scenario as a small risk assessment. Identify the asset, the actor, the action, and the security property at stake; then map the evidence to confidentiality, integrity, or availability. Distinguish a weakness from a threat and from the resulting business impact. State assumptions explicitly instead of treating every risk as equally likely.

For each proposed control, name who owns it, how it reduces likelihood or impact, and what evidence would show that it works. Prefer layered controls: prevention, detection, response, and recovery. In a real assessment, record scope and authorization before testing, preserve evidence, and avoid collecting personal data that is not needed.
