# Risk Management

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How independent is the organisation’s recovery copy?**

## Evidence review

1. List the production administrator, backup operator, key custodian and retention-policy owner. Compare effective rights instead of assuming that separate job titles mean separate control.
2. Read the last restore report. Compare recovery time with the recovery time objective and the age of recovered data with the recovery point objective. One can pass while the other fails.

## Estimating residual risk

> **Illustrative evidence** · A backup reduces downtime after data loss but the same administrator can delete both copies.

1. Write the failure scenario as loss of production plus loss of the backup under the same identity. This exposes the shared dependency.
2. Compare backup deletion rights with production administration rights. Check whether retention settings prevent deletion during the recovery period.
3. Read the most recent restore report and subtract recovery start from service availability. Compare that duration with the agreed objective.

**Interpretation** — A successful backup job proves data was copied. A timed restore from an independently protected copy provides much stronger recovery evidence.

## Assessment

> **Potential impact** · A common administrator or key dependency can defeat both primary storage and its recovery copy.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Separate backup custody and protect retention settings. Include key availability in recovery planning. |

## Retest

Restore a disposable dataset in an isolated recovery environment and record elapsed time, data age and integrity independently.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
