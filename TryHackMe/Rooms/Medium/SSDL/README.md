# SSDL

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

## Turning a requirement into release evidence

**Practice scenario** · A requirement says only project owners may export records.

The design needs an owner check. Implementation must enforce it at export time and tests must cover non-owners.

**How to verify** · Link the requirement to the policy function, a negative test and the release result. Define a monitoring event for denied exports.

[Back to Medium rooms](../README.md)
