# Nmap Post Port Scans

**Difficulty:** Medium
**Platform:** TryHackMe
**Official room:** Nmap Post Port Scans
**Estimated time:** 60 minutes

## Overview

This room covers the steps after discovering open ports: identify services and versions, attempt OS detection and traceroute, use Nmap’s Scripting Engine (NSE), and save output in formats suitable for later review and reporting.

## Tools and environment

- **Nmap** on the TryHackMe AttackBox or another system connected to the room network.
- The room’s assigned target machine. Use its current IP and only run the probes requested in the exercise.

## Task-by-task workflow

### 1. Introduction

Start the AttackBox and target machine, then note the assigned target IP. This room follows the basic and advanced port-scan rooms.

### 2. Service detection

First identify open ports, then request version detection on the relevant ports:

```bash
nmap -sV -p <PORTS> MACHINE_IP
```

Read the service name and version as Nmap’s fingerprint-based estimate. A version string is evidence to investigate, not proof that the service is vulnerable.

### 3. OS detection and traceroute

Use these options when the task calls for them:

```bash
sudo nmap -O MACHINE_IP
nmap --traceroute MACHINE_IP
```

OS fingerprinting depends on the target’s responses and may return a range or an uncertain guess. Traceroute shows the observed network path; firewalls and routing can hide hops. Record what the scan actually reports.

### 4. Nmap Scripting Engine (NSE)

The room introduces scripts that extend discovery and service checks. Run the script or category specified by the task, and inspect its output and any prerequisites:

```bash
nmap --script <SCRIPT_NAME> -p <PORTS> MACHINE_IP
```

Default scripts can also be requested with `-sC`. Read the script description before use; scripts vary in intensity and side effects. Use intrusive checks only where the room explicitly requires them.

### 5. Saving the output

Save results in the format needed for the task or report:

```bash
nmap -oN scan.txt MACHINE_IP
nmap -oX scan.xml MACHINE_IP
nmap -oG scan.gnmap MACHINE_IP
nmap -oA scan-results MACHINE_IP
```

The first three options produce normal, XML, and grepable output respectively; `-oA` writes the standard output set using a shared basename. Keep the saved command and target alongside the result so it can be reproduced.

### 6. Summary

Answer from the service/version, OS, traceroute, script, or saved-output evidence relevant to the question. Note uncertainty explicitly rather than treating a fingerprint as definitive.

## Room scope

Run scans and scripts only against the assigned TryHackMe machine. Do not apply NSE scripts to unrelated systems.

## Reconciling a service fingerprint

**Practice scenario** · A service report identifies a web server version that differs from the application inventory.

1. Map the reported endpoint to the load balancer or reverse proxy in the deployment diagram. This identifies the component that actually returned the banner.
2. Compare the observed version with the edge package inventory first. Then record the backend runtime version in a different column.
3. Use the release manifest and deployment time to reconcile version differences. A rolling update may leave several builds active temporarily.

**How to verify** · Attribute each version to the component supported by evidence. A proxy banner cannot establish the backend framework version.

[Back to Medium rooms](../README.md)
