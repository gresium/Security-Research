# Cloud Computing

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

## Why a second instance loses a session

**Practice scenario** · A user signs in and then intermittently appears logged out behind a load balancer.

If each instance holds its own session store, only the original instance recognises the cookie.

**How to verify** · Group successful and failed requests by backend ID. Verify shared session storage or document the limits of sticky routing.

[Back to Easy rooms](../README.md)
