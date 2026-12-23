# File Inclusion

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Who decides which language file the server loads?**

## Evidence review

1. Read the supplied application code from the language preference to the final resource loader. Identify the point where a simple locale becomes a file reference.
2. Compare the approved language catalogue with the mapping used by the renderer. A missing preference should lead to a documented default. An unrecognised value should never become an arbitrary loader instruction.

## File selection versus file interpretation

> **Illustrative evidence** · An application chooses a language file using a locale parameter.

1. Identify where the locale enters the supplied code and write down the supported language labels. A label describes a choice in the application.
2. Trace the label to the resource map. Check that each allowed value selects a predetermined template and that the default is fixed.
3. Read the unit tests for a valid locale, an absent preference and an unsupported locale. Compare which loader call, if any, each case produces.

**Interpretation** — Expected outcomes are an approved resource, a documented default or a controlled error. An invalid choice should never become a filesystem instruction.

## Assessment

> **Potential impact** · Allowing input to determine a server-side resource outside the catalogue can expose unrelated application content.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Map permitted locale labels to fixed templates and keep private files outside the rendering path. |

## Retest

Check supported, unknown and absent locales through unit fixtures. Inspect the resource actually selected, including the fallback.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
