# Firewall Fundamentals

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why did a firewall deny rule record no hits?**

## Evidence review

1. List direction, source, destination, protocol and port for the policy example. Check the platform’s decision model before assuming the most specific rule wins.
2. Read the effective rules in evaluation order. Compare rule identifiers and counters in the saved policy simulator. Existing connections can retain earlier state.

## Why a deny rule has no hits

> **Illustrative evidence** · A first-match policy allows the office subnet before a narrower deny for one workstation.

1. Write the source address, destination, protocol and port beside the rule list. Use one new connection so existing state cannot explain the result.
2. Read from the top and stop at the first rule matching every field. A broad subnet includes the individual workstation.
3. Use an offline policy simulator to compare the workstation with an allowed neighbour. Record each matching rule ID before and after a proposed ordering change.

**Interpretation** — Initially both match the broad allow. The corrected order should deny only the intended workstation while preserving the neighbour’s access.

## Assessment

> **Potential impact** · A broad permitted subnet can shadow a later rule intended to isolate one system.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Order policy exceptions according to the actual evaluation model and document their owners. |

## Retest

Compare the restricted host, an approved neighbour and unrelated traffic. Confirm each reaches the correct rule without changing normal access.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces firewalls as controls that allow or deny traffic according to policy. It covers rule direction, ports, protocols, state, and the difference between network filtering and host/application security.

## Walkthrough
1. **Read a rule.** Identify source, destination, protocol, port, direction, action, and order/priority. A broad allow rule can override the intended restriction.
2. **Apply least privilege.** Allow only required traffic between known segments. Avoid rules such as “any to any” or opening management ports to the internet.
3. **Understand state.** Stateful firewalls track connection state and usually allow return traffic for permitted sessions. Stateless rules evaluate packets independently.
4. **Test reachability.** Use the room's approved connection checks from the correct source network. A blocked result may arise from routing, host firewall, or service state.
5. **Review host and network controls.** A network firewall filters traffic at a boundary; a host firewall protects an individual endpoint. Neither replaces authentication or patching.
6. **Maintain rules.** Document owner, purpose, expiry, and review date. Remove stale rules and monitor denied/allowed traffic.

## Notes
For each scenario, draw the intended traffic path and state which rule permits or blocks it. Verify both the positive case and the prohibited case.

## Rule-review example
For every rule, write source, destination, direction, protocol/port, action, owner, and purpose. Evaluate rule order and stateful return traffic. Test an allowed path and a prohibited path from the correct network segment. A failed connection may be due to routing, host firewall, or service state, so verify where it is blocked. Remove stale broad rules, document expiry, and monitor both accepted and denied traffic.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
