# The CIA Triad

## Room objective
This completed room applies Confidentiality, Integrity, and Availability to systems and data. The CIA triad is a way to describe security goals and evaluate how an incident or control affects an organization.

## Walkthrough
1. **Identify the asset.** Determine whether the scenario concerns personal information, a transaction, a service, or a critical record.
2. **Test confidentiality.** Ask who is allowed to see the data and whether an unauthorized disclosure occurred. Encryption, access control, and data minimization support confidentiality.
3. **Test integrity.** Ask whether the data or system state can be changed without authorization and whether changes can be detected. Hashes, signatures, permissions, and audit trails support integrity.
4. **Test availability.** Ask whether authorized users can access the service when needed. Redundancy, backups, capacity planning, and recovery processes support availability.
5. **Map impact.** Many incidents affect multiple goals. Ransomware, for example, can impair availability and integrity, and may also involve data disclosure.
6. **Select controls.** Choose controls for the actual failure, then explain residual risk. A backup helps recovery but does not prevent data disclosure.

## Security notes
CIA is a classification aid, not a complete risk assessment. Consider authenticity, accountability, privacy, and safety where the scenario requires them. State the affected goal and evidence rather than labeling every incident “a CIA breach.”

## Scenario analysis
For each incident, identify the asset first, then ask whether information was disclosed, altered, or unavailable. Map disclosure to confidentiality, alteration to integrity, and destruction/denial to availability. Many incidents affect more than one property: ransomware can deny availability and alter data, while a data theft can compromise confidentiality. Select a control that directly addresses the failure and explain residual risk; backups aid recovery but do not prevent disclosure.

## Practical analysis workflow

Treat each scenario as a small risk assessment. Identify the asset, the actor, the action, and the security property at stake; then map the evidence to confidentiality, integrity, or availability. Distinguish a weakness from a threat and from the resulting business impact. State assumptions explicitly instead of treating every risk as equally likely.

For each proposed control, name who owns it, how it reduces likelihood or impact, and what evidence would show that it works. Prefer layered controls: prevention, detection, response, and recovery. In a real assessment, record scope and authorization before testing, preserve evidence, and avoid collecting personal data that is not needed.
