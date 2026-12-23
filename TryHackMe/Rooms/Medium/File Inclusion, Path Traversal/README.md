# File Inclusion, Path Traversal

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does a shared path prefix fail as a directory boundary?**

## Evidence review

1. Write the permitted root and resolved candidate as lists of directory names. The component docs has a different identity from docs-old despite the shared first characters.
2. Review canonicalisation, link policy and the actual file open as distinct operations. A correct comparison of strings is insufficient if the object can change between validation and use.

## A misleading directory prefix

> **Illustrative evidence** · The allowed directory is /srv/docs and the resolved file belongs to /srv/docs-old.

1. Split the paths into directory components. The allowed location ends with docs while the comparison location ends with docs-old. A character prefix treats those names as equivalent.
2. Compare the resolved path against the permitted root using the platform’s path-aware containment operation. Resolve links under the application’s documented policy.
3. Review unit cases for the root itself, a legitimate child, a sibling and a symbolic link. Check whether the same validated resource is used at open time.

**Interpretation** — The sibling must fall outside the permitted directory. A prefix-only check would incorrectly accept it because both names share the same first characters.

## Assessment

> **Potential impact** · The application may return a neighbouring department’s content outside the approved directory.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use path-aware containment and root-relative file operations that enforce the intended link policy on the object actually opened. |

## Retest

Cover the root, an authorised child, a sibling with a similar name and a link fixture. Confirm only allowed objects are returned.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective

A deployable web lab teaching file-inclusion and traversal flaws, PHP wrappers, escaping the application's base directory, and several lab-only paths from local file inclusion to controlled code execution.

## Environment and tools

Start the lab machine, wait about three minutes, then visit the assigned application from the AttackBox or a VPN-connected machine. Use a browser and Burp Suite/OWASP ZAP to inspect the page-selection request and change one parameter at a time.

## Official task sequence

1. **Introduction:** start the VM and review prerequisites (web architecture, PHP, and basic proxy use).
2. **Web Application Architecture:** identify where the application chooses templates/files and how user input reaches that decision.
3. **File Inclusion Types:** distinguish path traversal, local file inclusion (LFI), and remote file inclusion (RFI); establish a normal request baseline.
4. **PHP Wrappers:** follow the task's wrapper examples and observe how PHP stream wrappers change what the vulnerable include reads.
5. **Base Directory Breakouts:** test the application's configured base directory boundary with the traversal patterns provided in the room.
6. **LFI2RCE — Session Files:** trace where the lab application stores session data, then follow the task's controlled path from including that artifact to the requested proof.
7. **LFI2RCE — Log Poisoning:** use only the room's logs and target to understand how attacker-controlled log content can become executable when included.
8. **LFI2RCE — Wrappers:** complete the final wrapper-based LFI-to-RCE exercise exactly as specified by the room.
9. **Conclusion:** review impact and remediation.

## Evidence and safe handling

For each task, keep the URL/parameter, the supplied test value, the response evidence, and whether the result was file disclosure or code execution. Do not use these techniques outside the assigned TryHackMe VM. Defenses include fixed server-side file mappings, canonicalized path checks, allowlisted templates, least-privilege file access, and disabling unnecessary wrappers.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
