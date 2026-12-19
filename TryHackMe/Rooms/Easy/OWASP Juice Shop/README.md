# OWASP Juice Shop

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What business rule did the shop’s challenge actually demonstrate?**

## Evidence review

1. Read the challenge description and identify the affected business object. Record the expected actor, permitted action and legitimate state transition before reviewing the badge.
2. Compare the saved request timeline with the object history. A badge may appear on refresh after an earlier change. Attribute the outcome only to a corresponding business event.

## What a solved badge establishes

> **Illustrative evidence** · A challenge badge appears after several actions in the shop.

1. Read the challenge description and write the intended business rule in one sentence. That gives a precise expected outcome.
2. Order the recorded shop actions by time. Locate the last confirmed change to the relevant object before the badge appeared.
3. Compare the object state before and after that action. A page refresh can display a badge earned earlier.

**Interpretation** — Only attribute the result to a specific action when its event matches the change. Otherwise describe the sequence and leave the trigger uncertain.

## Assessment

> **Potential impact** · A solved badge provides limited evidence of which transaction or control failed.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Enforce the relevant ownership and business-state rules at the service that commits the change. |

## Retest

Compare approved, unrelated and already-completed transaction fixtures. Each must have the intended effect exactly once or none.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed application-security room uses the intentionally vulnerable Juice Shop to practice discovering and validating common web flaws through its challenge interface. The exercises reinforce reconnaissance, input testing, authentication, and evidence-based reporting.

## Tools
Browser, browser developer tools, Burp Suite Proxy/Repeater, and the Juice Shop score board/challenge descriptions.

## Walkthrough
1. **Map the application.** Browse major features, inspect requests and client-side assets, and note routes, forms, APIs, and user roles.
2. **Read the challenge objective.** Treat each challenge as a bounded test case. Identify the likely feature and data flow before sending payloads.
3. **Capture a baseline request.** Use Proxy and Repeater to replay the relevant request, changing one parameter at a time.
4. **Test the vulnerability class.** Apply the room's lesson for authentication, access control, injection, XSS, file handling, or other category. Confirm the effect in the application and challenge board.
5. **Record evidence.** Note request, response, affected object, account context, and the scoreboard confirmation. A challenge completion does not replace a clear explanation of root cause.
6. **Map defense to flaw.** Recommend server-side authorization, parameterized queries, output encoding, secure session management, or safe upload validation as appropriate.

## Safe practice
Juice Shop is deliberately vulnerable. Keep experiments inside the provided instance and avoid applying challenge payloads to real services.

## Challenge verification
For each challenge, read the objective and map it to a feature and vulnerability class. Capture the relevant request in Burp, establish normal behavior, then modify a single parameter or state. Confirm completion using the room scoreboard and preserve the request/response that proves the flaw. Explain the root cause, not just the challenge name. Match mitigations to the issue: authorization checks for access control, parameterization for injection, output encoding for XSS, and secure session handling for authentication flaws.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
