# Easy TryHackMe Rooms

Descriptions below summarize each room's learning focus. They are an organized room catalogue; individual walkthrough notes can be added beneath each entry as we work through the rooms.

## Offensive Security Intro

Introduces ethical hacking through a guided web application exercise. The room focuses on attacker thinking, finding exposed pages, and understanding how a weakness can affect a system.

## Defensive Security Intro

Introduces defensive security and the work of security operations teams. It covers monitoring, alert handling, and the controls defenders use to reduce and investigate attacks.

## Phishing - Merry Clickmas

Shows how phishing messages are created and assessed in a controlled exercise. It introduces social engineering, email lures, and common clues defenders use to identify malicious messages.

## Phishing Basics

Covers the mechanics of phishing and how users can be manipulated through email or other messages. It focuses on recognizing suspicious content and understanding the defensive response.

## Linux CLI - Shells Bells

Introduces Linux command-line navigation through a seasonal investigation. It practices listing files, moving through directories, reading hidden files, searching logs, and locating suspicious files.

## Linux CLI Basics

Introduces everyday Linux terminal commands for navigating files and directories and inspecting system information. It builds familiarity with the command line used in later security labs.

## Linux Shells

Explains shell environments and common shell usage. The room builds practical command-line confidence for interacting with Linux systems.

## Shells Overview

Introduces command shells and how they provide a text-based interface to an operating system. It compares common shell concepts and shows why shell fluency matters in security work.

## What the Shell?

Practices obtaining and using a shell in a lab environment. It covers common shell types, connecting to shells, and the basic steps involved in turning command execution into interactive access.

## Windows Basics

Introduces the Windows operating system, its interface, files, and core system concepts. It helps learners orient themselves before investigating or administering Windows hosts.

## Windows CLI Basics

Introduces command-line interaction on Windows and the commands used to inspect files and system state. It builds the foundation for later Windows administration and security tasks.

## Windows Command Line

Practices Windows command-line tools for navigating the filesystem and querying the operating system. The focus is on using commands efficiently instead of relying only on the graphical interface.

## Operating Systems: Introduction

Explains what operating systems do, including managing hardware, users, processes, memory, and filesystems. It also introduces common OS families and the ways users interact with them.

## How Websites Work

Explains the main components behind a website, including clients, servers, DNS, HTTP, and web content. It gives a foundation for understanding how browsers request and display pages.

## HTTP in Detail

Explores HTTP requests and responses, methods, status codes, headers, and cookies. The room shows how web traffic can be inspected and how these details matter during web security testing.

## DNS in Detail

Explains how domain names are resolved and how DNS records support internet services. It introduces common record types and the commands used to query DNS.

## Client-Server Basics

Explains how clients request services from servers and how those systems exchange data. It introduces the request-response model used by websites and many network applications.

## Computer Types

Surveys common computer categories and their roles, from personal devices to servers and embedded systems. It explains how hardware and intended use affect system design.

## Inside a Computer

Introduces core computer hardware, including processors, memory, storage, and peripherals. It explains how these components work together when a system runs software.

## Data Representation

Shows how computers represent numbers and other data using bits and binary. It connects binary and hexadecimal representations to the way information is stored and processed.

## Data Encoding

Explains how character encodings map numbers to text, including ASCII and Unicode. It also covers why mismatched encodings can produce unreadable text and how encoding issues can affect security.

## Putting It All Together

Connects foundational computing and networking concepts into a broader picture. It helps consolidate the ideas introduced across the beginner learning material.

## Virtualisation and Containers

Introduces virtual machines and containers and explains how they isolate workloads. It compares their basic architecture and shows where each approach is useful.

## Cloud Computing

Introduces cloud services, deployment models, and the shared-responsibility idea. It explains how cloud infrastructure differs from running systems only on local hardware.

## Intro to Docker

Introduces Docker containers, images, and basic container workflows. It explains how containerized applications are packaged and run, including security considerations around isolation.

## Intro to Cloud Security

Introduces cloud security concepts and the responsibilities shared by cloud providers and customers. It covers common risks and the controls used to protect cloud-hosted resources.

## Networking Concepts

Introduces the OSI and TCP/IP models, IP addressing, and how packets travel across networks. It provides the conceptual base for learning protocols and network security.

## Networking Core Protocols

Covers core TCP/IP protocols and common services such as DNS, HTTP(S), FTP, and email protocols. It explains what each protocol does and how to recognize its network traffic.

## Networking Secure Protocols

Explains how encryption and secure alternatives protect network communication. It covers TLS, secure web and email protocols, SSH, and VPN concepts.

## Passive Reconnaissance

Introduces information gathering from public sources without directly contacting the target. It covers tools and data sources such as WHOIS, DNS lookups, and public internet records.

## Active Reconnaissance

Introduces direct interaction with a target to discover hosts and services. It covers basic network discovery methods and explains how active probing differs from passive research.

## Nmap: The Basics

Introduces Nmap and its role in network discovery and service enumeration. It covers basic scan options and how to interpret results in an authorized lab.

## Nmap Basic Port Scans

Explains common TCP and UDP port-scanning techniques with Nmap. It compares scan behavior and teaches how to interpret open, closed, and filtered port results.

## Wireshark: The Basics

Introduces packet capture and analysis with Wireshark. It practices filtering traffic, inspecting protocols, and using packet details to understand network behavior.

## Tcpdump: The Basics

Introduces command-line packet capture with tcpdump. It covers selecting interfaces, filtering traffic, and saving or reviewing captures for investigation.

## Protocols and Servers

Introduces common application protocols and the servers that provide them. It explores how services communicate and the security implications of using plaintext protocols.

## Content Discovery

Shows how to find hidden files, directories, and resources on a web server. It introduces discovery techniques and explains how exposed content can reveal application functionality.

## Subdomain Enumeration

Covers methods for discovering subdomains associated with a target domain. It explains how subdomains expand the attack surface and how to validate findings safely.

## Authentication Bypass

Introduces weaknesses in login and authentication flows. It demonstrates how implementation mistakes can allow access without valid credentials and what defenders should check.

## IDOR

Explains insecure direct object references and broken object-level authorization. It practices testing whether changing an identifier exposes another user's data or actions.

## CSRF Introduction

Explains cross-site request forgery and how a browser can be induced to send an unwanted authenticated request. It covers the role of anti-CSRF protections and secure request design.

## Web Application Basics

Introduces web application structure, HTTP behavior, common components, and basic security concepts. It prepares learners to assess web applications and understand common vulnerability classes.

## SQL Fundamentals

Introduces relational databases and SQL queries, including retrieving and filtering records. It explains how applications use SQL to interact with stored data.

## Database SQL Basics

Covers foundational SQL concepts and database querying. It introduces tables, records, and query operations that underpin both application development and database security.

## JavaScript Essentials

Introduces JavaScript for web pages and explains how it adds interactivity. The room also considers security-relevant behavior such as client-side controls and unsafe script handling.

## Python Basics

Introduces Python variables, data types, conditionals, loops, functions, and simple scripts. It provides a programming foundation that can later support automation and security tooling.

## Python: Simple Demo

Uses a small guided programming exercise to demonstrate how Python code works. It introduces basic logic and shows how simple scripts can automate repetitive tasks.

## The CIA Triad

Explains confidentiality, integrity, and availability as core security goals. It uses practical examples to show how controls and incidents affect each part of the triad.

## Cryptography Basics

Introduces encryption, decryption, keys, and common cryptographic goals. It distinguishes ways data can be protected and prepares learners for more specific cryptography topics.

## Public Key Cryptography Basics

Explains asymmetric keys, public/private key pairs, and how they support encryption and digital signatures. It introduces the trust and key-management concepts behind public-key systems.

## Hashing Basics

Explains how cryptographic hashes create fixed-length representations of data. It covers integrity checking, password storage, and why hashes differ from encryption.

## Become a Hacker

Introduces the basic mindset and workflow of ethical hacking. It connects reconnaissance, identifying weaknesses, and responsible testing in a safe environment.

## Pentesting Fundamentals

Introduces the stages and responsibilities of a penetration test. It covers scoping, reconnaissance, exploitation, reporting, and the importance of written authorization.

## Security Engineer Intro

Introduces the role of a security engineer and the systems they help protect. It covers security controls, architecture, and how engineering decisions reduce risk.

## Vulnerabilities 101

Introduces what vulnerabilities are, how they are discovered, and how they can be exploited. It explains impact, severity, and the importance of remediation.

## Net Sec Challenge

Applies beginner network-security knowledge through practical challenges. It reinforces traffic analysis and the interpretation of network evidence.

## Metasploit: Introduction

Introduces the Metasploit Framework and its role in authorized security testing. It covers the framework's basic structure and how modules are selected and used in a lab.

## Metasploit: Meterpreter

Introduces Meterpreter sessions and common post-exploitation capabilities in a controlled environment. It focuses on understanding session interaction and the evidence these actions may leave.

## Burp Suite: Other Modules

Introduces Burp Suite modules beyond the core proxy workflow. It shows how specialized tools can support web application testing.

## Burp Suite: Repeater

Practices capturing, editing, and resending HTTP requests with Burp Repeater. It demonstrates how controlled request changes help test application behavior.

## Pickle Rick

A beginner web room that combines service enumeration and web exploitation in a themed lab. It practices discovering exposed content, using clues, and retrieving evidence from a target.

## OWASP Juice Shop

Uses the intentionally vulnerable Juice Shop application to practice web security testing. It introduces common web flaws through hands-on challenges.

## JWT Security

Introduces JSON Web Tokens and the role of signing and claims in web authentication. It explores common implementation mistakes and how to assess token handling.

## Enumeration & Brute Force

Covers account enumeration and password-guessing risks in web authentication. It focuses on recognizing weak login protections and the defensive controls that limit abuse.

## Session Management

Explains how web applications create, maintain, and invalidate user sessions. It covers cookies, session identifiers, and common weaknesses in session handling.

## Upload Vulnerabilities

Explores risks in file-upload features, including unsafe file types and insufficient validation. It covers how upload controls can be tested and what protections reduce the risk.

## Digital Forensics Fundamentals

Introduces digital forensics processes, evidence acquisition, and analysis. It explains how investigators preserve evidence and use artifacts to reconstruct activity.

## Logs Fundamentals

Explains why logs are essential evidence for monitoring and incident investigation. It introduces log sources and basic analysis of Windows and web-server records.

## Firewall Fundamentals

Introduces firewall rules and how firewalls control network traffic. It covers common firewall behavior and the role of filtering in a defensive architecture.

## IDS Fundamentals

Introduces intrusion detection systems and how they identify suspicious activity. It covers detection concepts, alerts, and the difference between detection and prevention.

## CyberChef: The Basics

Introduces CyberChef for transforming and analyzing data. It practices using recipes for common encoding, decoding, and data-inspection tasks.

## Hydra

Introduces Hydra as a network login testing tool in an authorized lab. It demonstrates how weak credentials can be tested and why rate limits, MFA, and strong passwords matter.

## CAPA: The Basics

Introduces CAPA for identifying capabilities in executable files. It explains how analysts use static indicators to understand what a suspicious program may do.

## REMnux: Getting Started

Introduces the REMnux toolkit and its role in malware analysis. It familiarizes learners with a Linux-based environment and tools used to inspect suspicious files.

## Gobuster: The Basics

Introduces Gobuster for directory, file, subdomain, and virtual-host enumeration. It covers wordlists and interpreting results during authorized reconnaissance.

## SQLMap: The Basics

Introduces sqlmap as a tool for testing SQL injection in authorized environments. It covers target assessment and how automated testing can reveal database query weaknesses.

## Introduction to SIEM

Explains how a SIEM centralizes, normalizes, and correlates logs from multiple sources. It introduces alerting and why centralized monitoring helps SOC analysts investigate activity.

## Moniker Link (CVE-2024-21413)

Examines a Microsoft Outlook vulnerability triggered through specially crafted Moniker Links. It explains the attack concept, impact, and defensive measures for reducing exposure.

## Incident Response Fundamentals

Introduces the incident-response lifecycle, from preparation and detection through containment, recovery, and lessons learned. It explains how structured response reduces impact and preserves evidence.

## SOC Fundamentals

Introduces the purpose and workflow of a security operations center. It covers analyst responsibilities, monitoring, alerts, and escalation.

## Logging for SOC

Explains how security teams use logs to detect and investigate suspicious activity. It introduces relevant log sources and the process of correlating events.

## FlareVM: Arsenal of Tools

Introduces FlareVM as a Windows environment for malware analysis and reverse engineering. It surveys the included tools and how analysts use them in a controlled lab.

## Vulnerability Management

Covers identifying, prioritizing, and remediating vulnerabilities across systems. It explains asset context, severity, and how a repeatable program reduces exposure.

## Identity and Access Management

Introduces identity lifecycle, authentication, authorization, and access control. It explains how IAM policies help ensure users receive appropriate access.

## Risk Management

Explains how organizations identify, assess, and treat security risks. It introduces likelihood, impact, and the role of risk-based decisions in security planning.

## The Lay of the Land

Introduces basic system and network enumeration from an attacker's perspective. It practices collecting useful information before deciding what to investigate next.

## Intro to Docker

Introduces container images and containers and how Docker runs packaged applications. It also highlights isolation and configuration choices relevant to security.

## Auditing and Logging

Introduces audit records and logging practices used to track system and user activity. It explains how reliable logs support accountability and investigations.

## Mother's Secret

A themed investigation room that uses clues and digital artifacts to uncover a hidden story. It practices careful evidence review and connecting findings across a case.

## Cyber Crisis Management

Introduces how organizations coordinate during a cyber crisis. It covers roles, communication, decision-making, and continuity under incident pressure.

## AI in Security - old sAInt nick

Explores ways artificial intelligence can be used in cybersecurity. It introduces practical AI-assisted security scenarios and considerations for using AI responsibly.

## Water Bottle

A beginner practical room built around identifying and exploiting a weakness in a small web target. It reinforces basic enumeration and methodical testing.

## Letter

A beginner investigation room focused on examining evidence and following clues to understand an incident. It practices structured analysis and documenting findings.

## LLMborgini

Introduces risks and security testing for large language model applications through a guided exercise. It focuses on how prompts and model behavior can expose weaknesses.

## Multi-Factor Authentication

Explains how MFA combines multiple authentication factors and why it strengthens account security. It introduces common MFA implementations and the importance of secure enrollment and recovery.
