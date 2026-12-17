# Nmap Live Host Discovery

## Room objective
This completed room compares Nmap host-discovery probes: ARP on a local Ethernet segment, ICMP, TCP SYN/ACK, and UDP probes. It demonstrates how subnet scope, routing, permissions, and filtering change the results.

## Tools and environment
Use the room's browser simulator for early command concepts, then the deployed lab network and AttackBox for practical discovery. Scan only the subnet shown in the room.

## Walkthrough

### 1. List targets without probing
Use `-sL` to expand a target range without sending discovery packets. The `-n` option skips DNS resolution, keeping the output focused on addresses:

```bash
nmap -sL -n 10.10.10.0/24
```

### 2. Discover local hosts
On a local Ethernet segment, privileged Nmap can use ARP discovery, which is often more reliable than ICMP because hosts generally must answer ARP for local communication. Compare with the room's instructed `-sn` command.

### 3. Compare routed probes
Test the room's ICMP echo/timestamp, TCP SYN/ACK, and UDP discovery examples against the authorized range. Interpret a response as evidence of liveness; silence may indicate filtering, not an offline host.

### 4. Understand scan context
Compare privileged and unprivileged behavior. Nmap may choose different TCP probes when raw packet access is unavailable. Read the command options and output to see which probe was used.

### 5. Answer using exact scope
Calculate the network and host range from the supplied CIDR, then match discovered addresses to the task question. Preserve the exact command and relevant result.

## Analyst notes
Record vantage point, privilege level, probe type, and target range. Host discovery is a first-pass technique; follow-up port scans should remain within scope and be justified by the task.

## A silent address in a discovery report

**Practice scenario** · An approved inventory lists a running server that a saved report marks down.

1. Record the inventory timestamp and the observation time in one timezone. A server can be running now but have been offline during collection.
2. Match the device identifier and lease interval with the address in the saved report. A reassigned address can create an apparent contradiction.
3. Compare host uptime with the network policy and firewall records for that interval. A functioning host can be deliberately silent to some traffic.

**How to verify** · Report no response from the recorded observation point. Mark the host offline only if independent evidence supports that conclusion.

[Back to Medium rooms](../README.md)
