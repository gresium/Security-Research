# Threat Modelling

## Room objective
This completed room uses structured analysis to identify system assets, trust boundaries, threats, and mitigations. It teaches a repeatable way to turn architecture diagrams and scenarios into prioritized security requirements.

## Walkthrough
1. **Set scope and assets.** Identify the system boundary, sensitive data, users, services, and business-critical operations. Exclude components outside the scenario unless they connect to the threat path.
2. **Draw the architecture.** Trace data flows among user, application, API, database, and external dependencies. Mark trust boundaries where identity, privilege, or control changes.
3. **Enumerate threats.** Apply the room's framework (including STRIDE where used) to each component and flow: spoofing, tampering, repudiation, information disclosure, denial of service, or elevation of privilege.
4. **Write concrete scenarios.** State actor/capability, entry point, weakness, target asset, and consequence. Avoid generic entries such as “hacking.”
5. **Prioritize.** Estimate likelihood and impact using the scenario's evidence and control state. Identify assumptions and uncertainty.
6. **Select mitigations.** Map controls to the attack path: authentication, authorization, integrity checks, encryption, rate limits, logging, segmentation, or recovery.
7. **Review residual risk.** Reassess after controls and note what remains, owner, and verification method.

## Output
A useful model links each threat to a component, data flow, impact, and testable mitigation. Update it when architecture or dependencies change.

## Drawing the trust boundary for exports

**Practice scenario** · A user requests a report. A queue worker generates it later and stores it for download.

Access may change between submission and collection. The worker also acts with its own service permissions.

**How to verify** · Draw the browser, API, queue, worker and storage. Mark where ownership is checked and what happens when access is revoked before download.

[Back to Medium rooms](../README.md)
