# Weaponizing Vulnerabilities

## Room summary

This completed room explores how a vulnerability is discovered, understood, and turned into a controlled demonstration of impact. It introduces exploit concepts and multi-stage exploitation, emphasizing that a finding becomes meaningful when its preconditions and consequences are proven.

## Tools and research

- Nmap or the room's enumeration utilities to establish service context
- Vendor advisories and vulnerability databases to validate affected versions
- Exploit documentation or source code to understand behavior
- Burp Suite or Metasploit only where the room target requires them
- A notes file to preserve evidence and explain the chain

## Walkthrough

### 1. Trace the vulnerability lifecycle

Start with the weakness and affected component. Establish how it was discovered or disclosed, which versions are affected, what prerequisites exist, and whether a patch or mitigation is available. Separate a vulnerability identifier from proof that the specific target is vulnerable.

### 2. Understand what an exploit does

Inspect the exploit's inputs, target assumptions, network behavior, privileges required, and side effects. A proof of concept may be unreliable, destructive, or tailored to one configuration. Explain the code or module before running it.

### 3. Validate the weakness

Use the room's evidence and target behavior to confirm that the preconditions match. Demonstrate the minimum observable result that proves the issue—such as controlled access or a safe proof of execution—without causing unnecessary changes.

### 4. Consider exploit chaining

The room discusses how individually limited weaknesses can combine. Build a chain as explicit stages: initial condition → first weakness → new access or information → second weakness → final impact. For each transition, identify the evidence and privilege boundary crossed. Do not claim a chain merely because multiple findings exist.

### 5. Complete the practical example

Follow the practical task against the assigned machine. Record the discovery method, exploit choice, required options, observed result, and any failure or retry. If the demonstration depends on a version or configuration, include that condition in the notes.

## Reporting and remediation

Describe the vulnerability, preconditions, reproducible evidence, impact, and confidence. Recommend patching or correcting the root cause; then address any additional weakness that enabled the chain. Keep exploitation limited to the authorized lab and clean up changes where the room requires it.

## Where the impact chain stops

**Practice scenario** · A lab report links a vulnerable component, an application error and a claimed privilege change.

1. Draw three boxes for the component, the observed failure and the claimed privilege change. Place one specific evidence reference under each box.
2. Compare the application error with service availability records. A single error response and a sustained outage have different consequences.
3. Review the before-and-after identity or permission records. Only a confirmed change supports a privilege impact claim.

**How to verify** · If the evidence ends at an application error, report that boundary. Document the supported remediation and identify the missing evidence without presenting an unverified chain as fact.

[Back to Medium rooms](../README.md)
