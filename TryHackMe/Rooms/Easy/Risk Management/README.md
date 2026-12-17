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

## Estimating residual risk

**Practice scenario** · A backup reduces downtime after data loss but the same administrator can delete both copies.

1. Write the failure scenario as loss of production plus loss of the backup under the same identity. This exposes the shared dependency.
2. Compare backup deletion rights with production administration rights. Check whether retention settings prevent deletion during the recovery period.
3. Read the most recent restore report and subtract recovery start from service availability. Compare that duration with the agreed objective.

**How to verify** · A successful backup job proves data was copied. A timed restore from an independently protected copy provides much stronger recovery evidence.

[Back to Easy rooms](../README.md)
