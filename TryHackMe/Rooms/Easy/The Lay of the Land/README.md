# The Lay of the Land

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Do these addresses describe one endpoint or several?**

## Evidence review

1. Start with the supplied asset inventory. Keep the short hostname, fully qualified name, interface address, lease period and stable device identifier as separate fields.
2. Compare physical and VPN assignment intervals. A device can hold two addresses simultaneously while the same address can refer to another device on a later date.

## A host appears to have two identities

> **Illustrative evidence** · A lab inventory shows a short host name, a fully qualified name and two IP addresses.

1. Create one inventory row per observed interface. Preserve the address, observation time and device identifier so historical leases stay distinguishable.
2. Compare the short name and fully qualified name with the asset register. A name suffix alone does not prove two records describe one device.
3. Review VPN assignment times and physical adapter records. Merge entries only when the device identifier and timeline agree.

**Interpretation** — A laptop can legitimately have two addresses at once. An address reused the following day may belong to a different device.

## Assessment

> **Potential impact** · Over-merging records can attribute another employee’s activity to the wrong machine. Under-merging can inflate incident scope.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Maintain time-bounded address mappings linked to managed device identities. |

## Retest

Reconcile a dual-interface laptop and a reassigned lease. Preserve two interfaces for the former and separate owners for the latter.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces host and network enumeration from an attacker's perspective. It focuses on gathering enough information to choose the next investigative step, rather than launching tools without a hypothesis.

## Walkthrough
1. **Establish scope and access.** Confirm the assigned host, current user, and available shell. Record the starting privilege level.
2. **Inspect the host.** Gather OS, hostname, users, groups, processes, running services, installed software, and network configuration using native commands.
3. **Inspect the network.** Identify local interfaces, routes, DNS configuration, listening ports, and reachable neighboring services as permitted.
4. **Search for useful context.** Review environment variables, accessible configuration files, scheduled tasks, and application directories. Protect secrets found in the lab.
5. **Prioritize leads.** For each observation, state why it may matter and what safe check could confirm it. Avoid collecting unrelated files or scanning out of scope.
6. **Write an enumeration record.** Record command, output, interpretation, confidence, and next step. Separate confirmed facts from hypotheses.

## Security perspective
The same information helps defenders harden systems. Remove unnecessary services, restrict privileges, protect configuration secrets, and monitor unusual enumeration activity.

## Enumeration record
Start with current user, groups, hostname, OS, network interfaces, routes, listening services, processes, and installed software. Then inspect likely security-relevant files and scheduled tasks using the permissions available. For each command, note why it is relevant and what output supports the next step. Avoid dumping unrelated files or credentials. Separate confirmed weaknesses from leads and stop at the room objective. The same inventory helps defenders identify unnecessary services and excessive permissions.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
