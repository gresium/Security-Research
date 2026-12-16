# Medium TryHackMe Rooms

Descriptions below summarize each room's learning focus. They are an organized room catalogue; individual walkthrough notes can be added beneath each entry as we work through the rooms.

## IDOR - Santa's Little IDOR

A seasonal hands-on room about insecure direct object references. It demonstrates how weak authorization checks can expose another user's data and how object-level access controls should be tested.

## Splunk Basics - Did you SIEM?

Introduces log ingestion, field extraction, and SPL searches in Splunk. The investigation follows suspicious web activity through logs to identify attacker behavior and reconstruct an attack sequence.

## Malware Analysis - Egg-xecutable

Introduces malware analysis in a sandboxed environment. It explores common analysis tools and techniques for examining a suspicious executable without running it unsafely.

## JavaScript: Simple Demo

Provides a practical introduction to JavaScript and the behavior of client-side code. It helps learners understand how scripts affect web applications and where security assumptions can fail.

## Race Conditions

Explains race conditions that occur when application behavior depends on the timing of concurrent requests. It practices identifying timing-sensitive flaws and understanding their impact.

## Burp Suite: Intruder

Introduces Burp Intruder for automating controlled web requests. It covers attack configuration and response analysis for authorized application testing.

## Nmap Live Host Discovery

Covers discovering active hosts with Nmap using ARP, ICMP, and TCP/UDP probes. It explains how network position and filtering affect discovery results.

## Nmap Advanced Port Scans

Explores advanced Nmap port-scanning techniques, including stealthier scan types and scan behavior. It teaches how to select and interpret scans in an authorized lab.

## Nmap Post Port Scans

Covers the steps after port discovery, including service/version detection, OS detection, Nmap scripting, and saving scan results.

## Protocols and Servers 2

Builds on common network protocol knowledge and explores secure communication and protocol attack scenarios. It focuses on how encryption and protocol design affect traffic analysis.

## File Inclusion

Introduces local and remote file-inclusion vulnerabilities and directory traversal. It practices identifying unsafe path handling and understanding how it can expose or execute files.

## File Inclusion, Path Traversal

Explores file inclusion and path-traversal weaknesses in web applications. It covers traversal, PHP wrappers, and ways vulnerable file access can lead to sensitive-data exposure or code execution.

## Prototype Pollution

Explains how attacker-controlled properties can alter JavaScript object prototypes. It explores exploitation paths such as property injection, XSS, or denial of service, alongside mitigations.

## OAuth Vulnerabilities

Explains OAuth flows, grant types, and common implementation mistakes. It demonstrates how weaknesses can expose tokens or enable account compromise, and how secure flow validation helps prevent them.

## Hammer

A medium-difficulty practical web room focused on enumerating and exploiting a target application. It combines reconnaissance, authentication testing, and exploitation in a controlled lab.

## SSRF

Explains server-side request forgery and how an application can be abused to make requests from its own server. It covers internal-service exposure, cloud metadata risks, and defensive validation.

## Include

A practical web exploitation room focused on file-inclusion behavior and unsafe server-side input handling. It develops the ability to identify an inclusion path and assess its impact.

## XXE Injection

Explains XML external entity injection and how unsafe XML parsing can disclose files or trigger server-side requests. It covers parser behavior and secure configuration.

## Server-side Template Injection

Explores template injection caused by rendering untrusted input as a server-side template. It covers detection, impact, and why templates must separate data from executable expressions.

## Advanced SQL Injection

Builds on SQL injection fundamentals with more complex techniques and database behavior. It practices identifying injection points and understanding the impact of unsafe query construction.

## Network Security Protocols

Explores protocols used to secure network communications and the risks of weak or misconfigured protocol choices. It covers secure alternatives and how protocols protect data in transit.

## Linux Privilege Escalation

Teaches how to assess a Linux host for misconfigurations that could allow a low-privileged user to gain elevated access. It covers enumeration and common escalation paths in a lab.

## Windows Privilege Escalation

Teaches how to enumerate a Windows host for weaknesses that could allow privilege escalation. It covers common misconfigurations and ways defenders can harden systems.

## Linux System Hardening

Covers security configuration for Linux systems, including reducing unnecessary exposure and strengthening access controls. It connects system administration choices to practical defense.

## Threat Modelling

Introduces structured threat modelling to identify assets, trust boundaries, threats, and mitigations. It helps turn system design information into prioritized security actions.

## OWASP API Security Top 10

Introduces major API security risks and how they affect application data and access. It focuses on common API weaknesses and practical ways to assess and mitigate them.

## AI Models & Data

Explores how AI models are trained and how data affects their behavior and security. It introduces model and data risks relevant to building and using AI systems.

## Containment

Covers the incident-response containment phase and how responders limit an active incident. It explains containment choices, trade-offs, and preserving evidence while reducing spread.

## DAST

Introduces dynamic application security testing against a running application. It explains what DAST can detect, how to interpret findings, and where it fits in a secure development process.

## SAST

Introduces static application security testing by examining source or compiled code without running the application. It covers findings, triage, and how static analysis fits into development.

## SSDL

Introduces the secure software development lifecycle and how security activities fit into each development phase. It covers integrating security requirements, reviews, testing, and remediation.

## Active Directory Basics

Introduces Active Directory concepts such as domains, users, groups, and authentication. It explains how directory services organize Windows environments and why they are important in security assessments.

## Network Device Hardening

Covers security practices for network devices such as routers and switches. It focuses on reducing exposed management access, strengthening configuration, and protecting network infrastructure.

## AI-Assisted Forensics Investigation

Uses AI-assisted investigation alongside host records to verify claims about an incident. It emphasizes validating AI-generated conclusions against evidence rather than accepting them without review.
