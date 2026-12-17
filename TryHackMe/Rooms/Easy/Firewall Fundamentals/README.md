# Firewall Fundamentals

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

## Practical analysis workflow

Preserve the original artifact and work on a copy where possible. Record its filename, size, source, and any hash the task asks you to calculate. Before searching content, determine the artifact type and identify the relevant time range, user, host, or process. Use the room's tool to filter for a concrete indicator, then pivot to surrounding records to establish context.

Keep a short evidence table with timestamp, source, observation, and interpretation. Separate facts directly present in the artifact from hypotheses. Correlate independent evidence before attributing an action, and note gaps such as missing logs or clock skew. Do not alter the provided evidence during analysis.
