# Security Principles

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Can the same person approve and release their own change?**

## Evidence review

1. Select one deployment record and trace the submitter, reviewer and final authoriser back to individual identities. Expand service-account actions to their human initiator where available.
2. Compare the approved revision with the deployed revision. A genuinely independent review can become irrelevant if the build changes afterwards.

## Separating approval from execution

> **Illustrative evidence** · A developer can submit, approve and deploy the same production change.

1. Locate a deployment record and identify the human submitter, reviewer and release approver. Expand service-account actions to the initiating identity where possible.
2. Compare the three IDs. Different workflow buttons can still represent one person acting under several permissions.
3. Check whether the approval applies to the deployed commit. A later code change can make an earlier review irrelevant.

**Interpretation** — A distinct reviewer approving the released revision supports separation of duties. A shared account leaves independence unverified.

## Assessment

> **Potential impact** · One identity controlling the whole release can introduce an unreviewed change without creating an obvious workflow error.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Bind independent approval to the exact release revision and retain emergency-access evidence. |

## Retest

Review a same-author approval, an independently approved change and an edit after approval. Only the approved unchanged revision should progress normally.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room summary

This completed foundation room applies the CIA triad, its adverse outcomes (DAD), security models, defence in depth, Zero Trust, trust-but-verify, ISO/IEC 19249 design principles, and the distinctions among vulnerability, threat, and risk.

## Concepts applied

- **Confidentiality, Integrity, Availability (CIA):** prevent unauthorized disclosure, alteration, and disruption.
- **Disclosure, Alteration, Destruction/Denial (DAD):** describe the corresponding harmful outcomes.
- **Asset:** something valuable that requires protection.
- **Vulnerability:** a weakness that can be exploited.
- **Threat:** a potential cause of harm that could exploit a weakness.
- **Risk:** the likelihood and impact of that event.
- **Controls:** technical, procedural, or physical measures that reduce risk.

## Walkthrough and reasoning

### 1. Establish the adversary and asset

For each scenario, identify what is being protected and who might threaten it. A control that is appropriate against accidental access may be inadequate against a capable, targeted attacker. Security decisions depend on value, threat capability, and operating context.

### 2. Map the incident to CIA and DAD

Ask what happened to the information or service:

- Was information exposed to an unauthorized party? This is a confidentiality failure / disclosure.
- Was information changed without authorization? This is an integrity failure / alteration.
- Was a service or asset made unavailable or destroyed? This is an availability failure / denial or destruction.

More than one property can be affected in the same incident.

### 3. Distinguish threat, vulnerability, and risk

Describe the actor or event separately from the weakness. For example, a threat actor may exploit an unpatched public service; the unpatched service is the vulnerability, and the business consequence plus likelihood forms the risk. Do not use “threat” and “vulnerability” as synonyms.

### 4. Apply security models and principles

Use the room’s model examples to reason about information flow and access. Bell–LaPadula is concerned with confidentiality. Defence in depth places multiple controls across a system so that one failure does not expose everything. Zero Trust requires explicit verification and appropriate authorization. Trust-but-verify checks important actions even when the source is normally trusted. Least privilege grants only the access necessary for a task.

### 5. Select controls and explain trade-offs

For each scenario, propose controls that address the identified failure: access controls, authentication, segmentation, encryption, monitoring, backups, or recovery procedures. Explain which risk each control reduces and what operational cost or residual risk remains.

## Takeaway

Perfect security is not attainable. The practical goal is to understand the adversary and asset, reduce likelihood and impact with layered controls, and verify that the controls work.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
