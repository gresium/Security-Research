# SSDL

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How does an owner-only export requirement become release evidence?**

## Evidence review

1. Turn the requirement into expected decisions for an owner, a team member without export rights and an anonymous visitor. Specify the project and operation so each test is unambiguous.
2. Trace the requirement to its design control, implementation, automated checks and release revision. Verify that the test result belongs to the exact version being promoted.

## Turning a requirement into release evidence

> **Illustrative evidence** · A requirement says only project owners may export records.

1. Rewrite the requirement as an expected decision for the owner, an unrelated user and an anonymous visitor. Specify which project the decision applies to.
2. Map each decision to a policy function and a corresponding automated test. Include loss of ownership between requesting and collecting an export.
3. Match the test run to the release revision. Review the production event that records rejected exports without retaining exported data.

**Interpretation** — A passing owner test proves only the allowed path. Release evidence also needs denied cases against the deployed revision.

## Assessment

> **Potential impact** · A requirement can appear complete in planning while the deployed version lacks its enforcement.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Link policy decisions and negative tests to release approval. Retain the deployed revision and responsible owner. |

## Retest

Review an ownership change between request and download. Confirm denial and check that the production audit event can represent that outcome.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room places security activities across the software development lifecycle. It demonstrates how requirements, design, coding, testing, release, and maintenance each offer opportunities to prevent or detect weaknesses earlier.

## Lifecycle walkthrough
1. **Requirements:** define security, privacy, availability, and compliance needs; translate them into testable acceptance criteria.
2. **Design:** document architecture and trust boundaries, conduct threat modelling, choose secure patterns, and review dependencies.
3. **Implementation:** follow secure coding standards, peer review changes, protect secrets, and use SAST and dependency analysis.
4. **Testing:** combine unit/security tests, DAST, manual testing, and abuse-case checks. Track findings to an owner and retest fixes.
5. **Release:** verify build provenance, configuration, approvals, secrets handling, and rollback plan before deployment.
6. **Operations:** monitor vulnerabilities and incidents, patch dependencies, review access, and feed lessons back into requirements.
7. **Apply to the room scenarios.** Identify which lifecycle stage missed the control and choose the activity that would have prevented or detected the issue.

## Deliverable
For each issue, record stage, security activity, owner, evidence, and verification. SSDL is a continuous loop integrated with delivery, not a one-time penetration test before release.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
