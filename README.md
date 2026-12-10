# Security-Research

This repository contains my hands-on security work across CTF platforms, my own labs, attack simulations I built myself, and self-directed technical investigations. Everything is documented — the commands, the methodology, what worked, what did not, and the conclusions drawn from each exercise. The goal is not just to complete challenges but to understand the underlying techniques well enough to explain and defend against them.

The repository is divided by platform and subject area. Each section has its own folder structure, and each individual lab or machine has its own dedicated writeup and supporting files. Nothing is shared or mixed between categories — if it belongs to HackTheBox, it is in HackTheBox, with its own documentation.

---

## HackTheBox

Machines and challenges organized by starting point and difficulty level. The Starting Point track (0, 1, 2) covers foundational machines designed to build core enumeration and exploitation skills progressively. Beyond that, easy-rated machines and standalone challenges each have their own folders containing full writeups — reconnaissance, enumeration, exploitation path, privilege escalation, and post-exploitation documented step by step.

## TryHackMe

A combination of guided labs, challenge rooms, and structured learning paths. Challenges are categorized by difficulty. Learning paths document completed modules with key techniques and takeaways from each. The regular labs section covers specific topic areas such as network traffic analysis, web application security, privilege escalation, and active directory fundamentals — each with its own notes and command reference.

## Labs

Standalone technical investigations and lab writeups covering full workflows from start to finish. This includes work done against my own infrastructure, domains I own, and systems I had explicit permission to test — as well as structured labs built around intentionally vulnerable environments. Each investigation is treated the same way: documented properly with full methodology, tools, commands, and findings.

Areas covered:

- Reconnaissance and OSINT — passive and active information gathering against real and simulated targets, including work against my own domain (securedefense.ch)
- Vulnerability Assessment and Penetration Testing — structured assessment methodology against intentionally vulnerable web applications
- Malware Analysis and Defense — payload generation, static analysis, VirusTotal detection, and network-level behavior monitoring
- Digital Forensics and Steganography — disk imaging, file recovery, and steganographic data extraction using forensic tooling

Each lab contains the full writeup, any scripts or commands used, and relevant output or evidence files.

## Simulations

Attack scenarios I designed and built myself — from setting up the environment to running the attack and documenting how it can be detected and stopped. Unlike the platform labs, nothing here is pre-built. Each simulation starts with a goal, a target setup, and a defined scope, and is then worked through the same way as every other lab: methodology, tools, commands, results, and what a defender would see on the other side. All simulations run in isolated environments I own and control.

---

## What Is Not Published

Not everything I work on ends up in this repository, and that is on purpose.

Real-world vulnerabilities I find outside of training platforms are reported privately and directly to the affected party. They are never published here — no company names, no affected systems, no vulnerability details, no data, and no proof-of-concept code. That stays the case even after a fix, unless the affected party explicitly agrees otherwise. The point of reporting is to get the problem fixed, not to collect material for a portfolio.

The same applies to anything covered by platform rules or confidentiality. Active HackTheBox machines are not published until they are retired, and work done under a non-disclosure agreement or for an employer stays private.

What is published here is the methodology and the learning — the parts that can be shared without putting anyone at risk.

---

## Legal and Scope

Every piece of work in this repository was done within clear legal boundaries. Testing a system without permission is illegal — in Switzerland under Art. 143bis StGB (unauthorised access to a data processing system), and under comparable laws almost everywhere else. Knowing how an attack works does not make it acceptable to run it against someone else's system.

The work here falls into one of these categories:

- **Training platforms** — HackTheBox, TryHackMe and similar platforms that are built for security training and explicitly allow attacking their machines within their terms of service
- **Intentionally vulnerable systems** — applications and environments designed to be broken, run locally or in isolated lab networks
- **My own infrastructure** — domains, servers, and systems I own and control, including the environments I build for simulations
- **Authorised targets** — systems where I had explicit written permission from the owner, with a defined scope, before any testing started

Anything outside of these categories is not tested. Real-world findings that come up during normal use are handled through private, responsible disclosure as described above — not exploited, not published.

The content in this repository is shared for educational and defensive purposes. The techniques documented here are only to be used on systems you own or are explicitly authorised to test. I take no responsibility for misuse of any information in this repository.

---

<p align="center">
  Author<br>
  <b>Gresa Hisa</b>
</p>
