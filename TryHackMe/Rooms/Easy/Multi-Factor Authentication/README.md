# Multi-Factor Authentication

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Do two login screens prove two independent factors?**

## Evidence review

1. Inventory the proofs collected at each stage. Classify them as knowledge, possession or inherence. A password and PIN both depend on knowledge.
2. Trace account recovery and factor replacement separately. Identify who approves a replacement and what evidence is required. A recovery route can determine the effective strength of the entire system.

## Two steps with one factor

> **Illustrative evidence** · A service asks for a password and then a memorised PIN.

1. List the proofs the user supplies at each screen. Name the factor category for each rather than counting the number of prompts.
2. Classify a password and a remembered PIN as knowledge. Compare this with a registered security key whose possession is verified cryptographically.
3. Review the recovery policy to see which proofs can replace a lost factor. A weak recovery channel can reduce effective protection.

**Interpretation** — Both original prompts are knowledge checks. Adding a separately verified possession factor changes the factor count.

## Assessment

> **Potential impact** · A service can appear to require MFA while its normal or recovery flow relies on one underlying factor.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Require distinct verified factors and protect enrolment, recovery and replacement with comparable assurance. |

## Retest

Review policies for normal login, lost device and recovery completion. Confirm a recovery event is logged and superseded factors are retired.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room explains MFA, the factor categories, common implementations, and the importance of secure enrollment and recovery. It shows how a second factor reduces the impact of stolen passwords without making accounts invulnerable.

## Walkthrough
1. **Classify factors.** Knowledge (password/PIN), possession (security key/device), and inherence (biometric) are different factor types. Two passwords are not two factors.
2. **Compare methods.** Review authenticator codes, push approval, hardware security keys, SMS, and biometrics. Consider phishing resistance, device compromise, recovery, and usability.
3. **Follow enrollment.** Verify the account owner before registering a factor, bind it securely, and provide recovery codes through a protected channel.
4. **Test authentication and recovery.** Complete the room's login flow and observe how lost devices are handled. Recovery must not be weaker than normal authentication.
5. **Assess fatigue and interception.** Push approval can be abused through repeated prompts; SMS can be vulnerable to SIM swapping; codes can be phished. Use number matching or phishing-resistant keys where possible.
6. **Apply policy.** Require stronger MFA for privileged, remote, and sensitive actions, and monitor factor changes.

## Takeaway
MFA improves account security when enrollment, authentication, and recovery are all protected. It complements strong unique passwords and conditional access controls.

## Enrollment and recovery checks
Test enrollment, login, factor change, lost-device recovery, and account reset as separate flows. Confirm a second factor is independent of the password and that recovery does not bypass MFA with weaker verification. Compare TOTP, push, SMS, and hardware-key phishing resistance. Use number matching or FIDO-style keys for privileged access where available. Record factor changes and alert on unexpected enrollment; MFA only helps if recovery and session controls are also secure.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
