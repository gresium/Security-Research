# Prototype Pollution

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Where did an unexpected JavaScript option come from?**

## Evidence review

1. Read the expected configuration keys from the application schema. Compare an object’s own properties with the values returned by normal lookup. JavaScript can consult a prototype when a key is absent.
2. Trace where defaults are applied and which settings influence permissions. A missing flag should reach an explicit safe default even when another object supplies inherited data.

## Why an absent option appears enabled

> **Illustrative evidence** · An options object has no own property called enabled but reading it returns true.

1. Inspect `Object.keys(options)` in the supplied JavaScript example. It lists the object’s own enumerable keys, which can differ from values accessible through lookup.
2. Compare `Object.hasOwn(options, 'enabled')` with `options.enabled`. Record the ownership result separately from the resolved value.
3. Review the code that assigns defaults. Sensitive options should come from explicitly validated properties or a safe default rather than an inherited value.

**Interpretation** — False for ownership and true for lookup indicates that the property was inherited in an ordinary object. A missing key should not grant permission.

## Assessment

> **Potential impact** · A permission decision based on inherited state can unexpectedly affect unrelated requests.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Validate accepted keys, require ownership for sensitive fields and supply explicit defaults from trusted configuration. |

## Retest

Use independent objects with missing, false and true own properties. Confirm inherited values never grant a sensitive permission.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective

Explore JavaScript prototype pollution in a vulnerable social-media application. The room covers how prototype inheritance works, client-side XSS, property injection, denial of service, automation, and mitigations.

## Environment and tools

1. Start the AttackBox (or connect through the TryHackMe VPN) and the lab VM.
2. Wait 1–2 minutes after the machine reports ready so the app's initialization scripts finish.
3. Open the target web app and use the browser's developer tools/Burp Suite to inspect requests and responses.
4. Use only the room application and its test data.

## Task-by-task workflow

1. **Introduction:** read the objective and connect to the vulnerable social-media app.
2. **Essential Recap:** refresh JavaScript object properties, prototype inheritance, and how an object's property lookup can fall back to its prototype.
3. **How it Works:** compare a normal object with the shared prototype in the task's example. Identify the unsafe merge/assignment path that lets untrusted properties affect other objects.
4. **Exploitation — XSS:** follow the room's client-side exercise. Trace the polluted property to the DOM/rendering behavior and verify the effect in the lab browser.
5. **Exploitation — Property Injection:** inspect the affected application behavior and identify which property/value is inherited or injected. Confirm the impact from the application's response rather than assuming every pollution is exploitable.
6. **Exploitation — Denial of Service:** complete the room's controlled DoS demonstration only on the local lab app. Record the input and observable failure; do not reuse it against external services.
7. **Automating the Process:** use the automation method/tool introduced by the room against the lab endpoint and compare its results with your manual test.
8. **Mitigation Measures:** review how to avoid unsafe recursive merges, validate schemas, reject dangerous keys, and use safe object construction. Verify the proposed mitigation blocks the polluted property without breaking normal functionality.
9. **Conclusion:** complete the room and preserve the key request/response evidence.

## What makes a finding meaningful

Prototype pollution is a root cause, not necessarily the final impact. Document the polluted property, affected object, reachable sink, and demonstrated consequence (XSS, property injection, or denial of service).

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
