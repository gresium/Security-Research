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

## Practical analysis workflow

Start by identifying the lab interface, target address, and whether the task uses live traffic or a supplied capture. Establish a normal baseline first. Then vary one factor at a time—destination, protocol, port, flag, or filter—and compare the resulting packets or command output. Preserve the exact command and relevant output so the finding can be repeated.

When a result is unexpected, check name resolution, routing, interface selection, local firewall behavior, and whether the target is reachable before changing scan options. Explain what the evidence proves and what it does not prove: a filtered port does not establish that a service is absent, and a single response is not a complete inventory.
