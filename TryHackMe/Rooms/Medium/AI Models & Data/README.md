# AI Models & Data

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Can the model recognise the validation examples from training?**

## Evidence review

1. Group the dataset by original ticket or document ID before counting samples. Revisions can appear as separate rows even when most content is identical.
2. Compare the entity IDs on both sides of the split. Record when preprocessing and vocabulary fitting happened. Information used before separation can leak into the evaluation.

## Why validation scores look too good

> **Illustrative evidence** · Multiple versions of the same customer ticket appear in training and validation data.

1. Count unique original ticket IDs independently in the training and validation sets. Multiple revisions can inflate the apparent sample count.
2. Compute the intersection of those two ID sets. Any shared original ticket is a potential information leak even if individual revisions differ.
3. Split by original ticket before preprocessing, fit transformations on training data only and evaluate again with the same metric.

**Interpretation** — Zero shared IDs establishes separation by ticket. A lower score after regrouping suggests the original evaluation benefited from related examples.

## Assessment

> **Potential impact** · Inflated validation scores can lead to deployment of a model that performs poorly on genuinely new cases.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Split by original entity, fit transformations on training data and record dataset lineage with the model version. |

## Retest

Evaluate on an untouched group-separated set. Confirm zero shared ticket IDs and compare class-level metrics against the original run.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room examines the model lifecycle and the role of data in AI security: collection, labeling, training, storage, deployment, and inference. It develops an understanding of data-related risks and how model behavior can be affected.

## Walkthrough
1. **Map the lifecycle.** Identify training, validation, and inference data; model artifacts; users; and deployment components in the room scenario.
2. **Trace provenance and permissions.** Ask where the dataset came from, whether it may be used for this purpose, who can modify it, and how versions are tracked.
3. **Assess data quality and poisoning.** Look for malicious or biased examples that could change model behavior. Distinguish ordinary label error from deliberate manipulation and consider how evaluation data might reveal it.
4. **Consider privacy leakage.** Determine whether sensitive records are included in training or prompts and whether outputs could reveal them. Minimize data and restrict access.
5. **Protect artifacts.** Secure model weights, training code, datasets, and API credentials; verify integrity and limit who can deploy a model.
6. **Evaluate before release and monitor after.** Test expected and adversarial inputs, track drift, log model/version and prompt context safely, and establish rollback procedures.

## Notes
For each risk, state lifecycle stage, data/model asset, attacker influence, observable evidence, impact, and mitigation. Do not upload private data to an unapproved external model.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
