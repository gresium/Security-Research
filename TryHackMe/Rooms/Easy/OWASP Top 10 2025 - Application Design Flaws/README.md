# OWASP Top 10 2025: Application Design Flaws

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Where must a purchase limit be enforced?**

## Evidence review

1. Express the invariant as the total committed quantity per customer and event across every sales channel. The web interface describes only one entry point.
2. Compare reservation records by account and event. Define how pending and cancelled tickets count before assessing the final total. Review the transaction that commits the allocation.

## A limit enforced on only one channel

> **Illustrative evidence** · The checkout UI limits purchases to two tickets while the mobile workflow uses a separate endpoint.

1. Define the invariant as total committed tickets per customer and event across both channels. The screen showing two available slots is only a view.
2. Group confirmed reservations by customer and event. Add web and mobile quantities before comparing with the limit.
3. Review where the total is enforced during the final reservation transaction. Independent checks on earlier screens may see stale totals.

**Interpretation** — Two web tickets plus one mobile ticket exceeds the limit by one. Cancelled reservations should be treated according to the documented business rule.

## Assessment

> **Potential impact** · Independent channel limits can allow overselling even when every individual screen follows its own rule.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Enforce the shared limit at the reservation boundary with a consistent transaction decision. |

## Retest

Review combined web and mobile fixtures at the limit and one above. Only valid totals may be committed.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room summary

This completed room examines four OWASP Top 10 2025 categories through application-design scenarios and practical exercises: A02 Security Misconfiguration, A03 Software Supply Chain Failures, A06 Insecure Design, and A10 Mishandling of Exceptional Conditions.

## Practical environment and tools

Start the room's practical VM and access the application from the AttackBox or a VPN-connected browser. Use the browser's developer tools or Burp Suite to inspect requests and responses. The focus is on why the design or configuration creates risk, not on collecting flags alone.

## Walkthrough

### 1. A02: Security Misconfiguration

Review the exposed application behavior and configuration clues supplied by the task. Look for unsafe defaults, unnecessary functionality, excessive information disclosure, and controls that are absent or inconsistent. Verify the effect from the application's response rather than assuming a setting is vulnerable because it looks unusual.

### 2. A03: Software Supply Chain Failures

Trace the dependencies, packages, services, or models the application trusts. Determine how the component is obtained, versioned, and verified. Explain how a compromised or unmaintained dependency can affect the application even if its own source code is correct.

### 3. A06: Insecure Design

Identify the intended workflow and its trust boundaries. Ask what security property is missing from the design—for example, whether a sensitive action has a server-side authorization check or whether a workflow permits an unsafe state transition. Propose a design control before implementation-level patches.

### 4. A10: Mishandling of Exceptional Conditions

Exercise the room's error and edge-case behavior. Observe how invalid states, failed dependencies, unexpected input, or timeouts are handled. Check whether the application fails safely or exposes sensitive details, bypasses controls, or leaves data inconsistent.

### 5. Consolidate the findings

For each scenario, record the precondition, observed behavior, security impact, and a design or configuration fix. Distinguish a root-cause control from a compensating control such as monitoring.

## Key takeaway

These categories often arise from architectural decisions and operational processes. Secure defaults, dependency verification, explicit trust boundaries, and safe error handling should be designed and reviewed before deployment.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
