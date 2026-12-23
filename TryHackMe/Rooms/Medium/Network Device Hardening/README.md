# Network Device Hardening

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why should the management plane have its own access policy?**

## Evidence review

1. Separate traffic forwarded through the switch from traffic addressed to its administration services. These reach different components and can be governed independently.
2. Read the management interface binding, approved administrator networks and applied policy. Match the saved decision to the interface and direction on which it was evaluated.

## Separating management from ordinary traffic

> **Illustrative evidence** · A switch forwards user traffic normally and its administration page also responds on the user network.

1. Draw separate paths for ordinary forwarded traffic and requests addressed to the device itself. Only the second goes to the management service.
2. Compare the management interface binding and source restrictions with the approved administration network. Record the responsible rule and interface.
3. Review policy simulation results for an administrator, an ordinary user and normal through-traffic. This guards against an accidental forwarding outage.

**Interpretation** — The approved administrator retains access, the ordinary user is denied management and normal traffic continues through the device.

## Assessment

> **Potential impact** · Ordinary network users could reach sensitive administration functions even when user traffic segmentation works correctly.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Restrict management to approved paths, require individual administrator identities and retain a recovery route. |

## Retest

Review policy results for a permitted administrator, an ordinary user and normal through-traffic. Only management access should become more restrictive.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room hardens routers, switches, firewalls, and network management planes. It focuses on reducing exposed administration, securing configuration and protocols, and limiting the impact of compromised network infrastructure.

## Review workflow
1. **Map device role and interfaces.** Identify management plane, data plane, VLANs, routing, and which networks should administer each device.
2. **Review management access.** Replace default credentials, restrict admin access to a dedicated management network, use SSH/HTTPS, disable Telnet/HTTP, and require MFA or centralized authentication where supported.
3. **Harden services and protocols.** Disable unused listeners, use SNMPv3 instead of community-string versions, update firmware, and remove insecure legacy ciphers/protocols.
4. **Inspect configuration.** Review ACLs, VLAN segmentation, unused switch ports, trunk configuration, routing protocols, and backup storage. Apply least privilege and avoid broad any-any rules.
5. **Enable audit and monitoring.** Centralize logs, synchronize time, alert on configuration changes, and protect configuration backups.
6. **Verify changes.** Test authorized and unauthorized management paths, confirm critical forwarding still works, and document rollback.

## Notes
A secure configuration must preserve network availability. Record finding, device, setting, risk, change, and verification rather than applying a blanket template to every device.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
