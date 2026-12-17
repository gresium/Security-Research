# Burp Suite: Intruder

**Difficulty:** Medium
**Platform:** TryHackMe
**Official room:** Burp Suite: Intruder

## Overview

The room teaches how to automate requests with Intruder. It progresses from positions and payloads through the Sniper, Battering Ram, Pitchfork, and Cluster Bomb attack types, then applies them in practical examples and a challenge.

## Tools and setup

- Burp Suite with an intercepting proxy configured for the TryHackMe lab browser.
- The room’s target application and supplied payload lists.
- Use only the target and request rate allowed by the room.

## Task workflow

1. **Introduction / What is Intruder:** capture a normal request in Proxy history, right-click it, and choose **Send to Intruder**. Keep the original request as a baseline.
2. **Positions:** in the Positions tab, review Burp’s automatic markers. Clear them and mark only the parameter value the task asks you to vary. Avoid changing session cookies or unrelated fields.
3. **Payloads:** load the room’s wordlist or enter the task’s small candidate set. Confirm the payload is inserted into the intended marker.
4. **Attack types:** choose based on how payloads map to markers:
   - **Sniper:** one payload set, testing positions in turn.
   - **Battering Ram:** the same payload is inserted into every marked position.
   - **Pitchfork:** multiple payload sets advance in parallel, pairing values by position.
   - **Cluster Bomb:** tries combinations across payload sets; this can create many more requests.
5. **Practical example and challenge:** launch the attack, compare response status, length, time, and any task-specific grep matches. Inspect outliers in the response pane and replay promising candidates manually.
6. Record the request, marker positions, attack type, payload list, and response evidence needed for each answer.

## Interpretation and responsible use

An unusual status code or response length is a lead, not proof. Compare it with the baseline and verify the application behavior. Keep payload counts and request speed low enough for the lab; do not run Intruder against public targets without explicit authorization.

## Interpreting a response-length outlier

**Practice scenario** · One result in a saved Intruder table is 60 bytes longer than neighbouring rows.

1. Choose the outlier and a typical row from the saved result set. Compare request length, response status and body length separately.
2. Inspect both saved responses in the comparison view. Mark reflected input, changing timestamps and request IDs before interpreting the remaining text.
3. Compare the stable message and the application’s recorded decision. A longer value echoed in two places can account for a large difference.

**How to verify** · If an input grew by 30 bytes and appears twice, that alone explains 60 extra bytes. A length difference provides no independent evidence of access.

[Back to Medium rooms](../README.md)
