# Cloud Computing

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does a cloud login work only intermittently?**

## Evidence review

1. Order the load-balancer events for one anonymised session by time. Keep serving instance and zone beside each decision.
2. Compare application events for lookup failure, validation failure and expiry. A local store, different signing configuration or clock skew can all produce alternating success.

## Why a second instance loses a session

> **Illustrative evidence** · 09:00 node A login OK · 09:01 node B anonymous · 09:02 node A authenticated

1. Group requests by an anonymised session reference. This avoids mixing two browsers belonging to the same person.
2. Add the serving instance ID to each row. Compare the session result within each node before looking at total failures.
3. Review the deployment configuration for the session backend and key consistency. Local memory and different signing keys can produce similar symptoms.

**Interpretation** — The example isolates the difference to node B. Check its session lookup and validation errors before deciding a shared store alone will fix it.

## Assessment

> **Potential impact** · Users can lose work during scaling, and logout decisions may differ between replicas.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Keep session validation and revocation consistent across the deployment. |

## Retest

In staging verify ordinary sign-in across two replicas, then confirm both reject the revoked session after logout.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces cloud service models, deployment models, elasticity, and shared responsibility. It explains how organizations consume compute, storage, and platform services without operating every physical component themselves.

## Walkthrough
1. **Identify the service model.** Infrastructure as a Service provides configurable compute/network/storage; Platform as a Service manages more of the runtime; Software as a Service delivers a complete application. Responsibility shifts as abstraction increases.
2. **Compare deployment models.** Public, private, hybrid, and community cloud describe who uses and operates the environment. They do not automatically determine whether the environment is secure.
3. **Understand elasticity and measured service.** Cloud resources can scale and are billed by usage. This improves flexibility but makes identity controls, budgets, and monitoring important.
4. **Apply shared responsibility.** The provider secures the underlying cloud infrastructure; the customer remains responsible for areas such as identities, data, configurations, and workloads according to the service model.
5. **Assess a scenario.** Identify the data, identity, network, and service under discussion, then determine who configures and monitors each control.
6. **Connect security controls.** Use least privilege, strong authentication, encryption, logging, backups, and configuration review. Misconfigured storage or overly broad access can expose data even when the provider's infrastructure is operating correctly.

## Takeaway
Cloud is an operating model, not a security guarantee. Always identify the exact service and responsibility boundary before deciding which control is missing.

## Apply shared responsibility to a scenario
For each service in the room, list controls owned by the provider and customer. In IaaS, the customer generally manages guest OS patching, network rules, identity, and data; in SaaS, the provider manages more of the stack, but the customer still manages users, access, and data handling. For PaaS, locate the boundary around runtime and application code. Then identify a concrete misconfiguration—public storage, overly broad role, exposed key, or unpatched workload—and assign the correct owner and remediation.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
