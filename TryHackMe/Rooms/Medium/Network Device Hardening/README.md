# Network Device Hardening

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

## Separating management from ordinary traffic

**Practice scenario** · A switch forwards user traffic normally and its administration page also responds on the user network.

1. Draw separate paths for ordinary forwarded traffic and requests addressed to the device itself. Only the second goes to the management service.
2. Compare the management interface binding and source restrictions with the approved administration network. Record the responsible rule and interface.
3. Review policy simulation results for an administrator, an ordinary user and normal through-traffic. This guards against an accidental forwarding outage.

**How to verify** · The approved administrator retains access, the ordinary user is denied management and normal traffic continues through the device.

[Back to Medium rooms](../README.md)
