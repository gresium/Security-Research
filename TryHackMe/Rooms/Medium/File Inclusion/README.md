# File Inclusion

**Difficulty:** Medium  
**Platform:** TryHackMe  
**Official room:** [File Inclusion](https://tryhackme.com/room/fileinc)

## Overview

The room introduces local file inclusion (LFI), remote file inclusion (RFI), and directory traversal. It uses a deployable web application to show how user-controlled paths can cause unintended files to be read or included.

## Tools and setup

- Browser and Burp Suite Repeater.
- TryHackMe AttackBox or VPN-connected machine.
- The room target and its supplied files. Do not substitute another host or path.

## Task workflow

1. **Introduction and architecture:** start the lab and note the target IP. Browse the application and identify whether page content is selected through a URL path or parameter.
2. **Directory traversal:** establish a normal request, then follow the task’s traversal examples. Compare the response to determine whether the application normalizes or restricts the requested path.
3. **Local File Inclusion:** identify the file-selection parameter, send the ordinary request to Repeater, and modify only that value using the task’s path. Use the file named by the room and verify disclosure in the response.
4. **Remote File Inclusion:** where the task covers RFI, determine whether the runtime is configured to retrieve remote resources. Use only the room’s controlled resource and record the server-side response.
5. **Wrappers and impact:** follow the specific room task that introduces any PHP wrapper. Record the exact wrapper, parameter, and evidence; do not apply wrapper payloads to systems outside the lab.
6. **Remediation:** avoid constructing filesystem paths from raw input. Prefer fixed server-side identifiers, canonicalize and constrain paths to an approved directory, disable unnecessary remote inclusion, and run the web process with least privilege.

## How to document a result

Record the baseline URL, changed parameter, response evidence, and the file or resource accessed. A reflected input string is not enough to establish file inclusion; verify that the server actually returned content from the selected resource.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/fileinc)
- [TryHackMe: Local File Inclusion guide](https://tryhackme.com/resources/blog/lfi)
- [OWASP: Path Traversal](https://owasp.org/www-community/attacks/Path_Traversal)
