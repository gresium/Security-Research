# AI Models & Data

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

## Why validation scores look too good

**Practice scenario** · Multiple versions of the same customer ticket appear in training and validation data.

A random row split can distribute near duplicates across both sets. The model may recognise the ticket instead of generalising.

**How to verify** · Group by original ticket ID before splitting. Compare validation scores and document dataset versions, split rules and duplicate counts.

[Back to Medium rooms](../README.md)
