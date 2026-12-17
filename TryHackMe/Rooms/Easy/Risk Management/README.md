# Risk Management

## Room objective
This completed room introduces a repeatable way to identify, analyze, evaluate, treat, and monitor cybersecurity risks. It distinguishes risk from an isolated vulnerability or a scanner severity score.

## Assessment workflow
1. **Define context.** Identify business objective, scope, stakeholders, and risk criteria.
2. **Identify assets and scenarios.** State what could happen, to which asset, through which threat and vulnerability, and under what conditions.
3. **Analyze likelihood and impact.** Use evidence such as exposure, exploit prerequisites, threat activity, control strength, and business consequence. Be explicit about uncertainty.
4. **Evaluate and prioritize.** Compare the risk with the organization's tolerance and rank against other risks. A high technical score may have low business impact, or vice versa.
5. **Choose treatment.** Mitigate with controls, avoid the activity, transfer some financial impact, or accept residual risk through an accountable owner.
6. **Record residual risk.** State what remains after controls, who accepts it, and when the decision expires or is reviewed.
7. **Monitor changes.** Reassess after system changes, incidents, new exploits, or changes in business criticality.

## Reporting
Use a risk statement format: because of a condition, a threat may cause an impact to an asset. This keeps the discussion tied to action rather than vague labels.

## Risk statement method
Write each scenario as “Because [condition], [threat/event] may cause [impact] to [asset].” Estimate likelihood and impact from evidence, note uncertainty, then compare with the organization's tolerance. Select treatment—mitigate, avoid, transfer, or accept—with an accountable owner. Document residual risk after controls and a review date. Reassess after architecture changes, new exploits, incidents, or changes in asset value.

## Practical analysis workflow

Treat each scenario as a small risk assessment. Identify the asset, the actor, the action, and the security property at stake; then map the evidence to confidentiality, integrity, or availability. Distinguish a weakness from a threat and from the resulting business impact. State assumptions explicitly instead of treating every risk as equally likely.

For each proposed control, name who owns it, how it reduces likelihood or impact, and what evidence would show that it works. Prefer layered controls: prevention, detection, response, and recovery. In a real assessment, record scope and authorization before testing, preserve evidence, and avoid collecting personal data that is not needed.
