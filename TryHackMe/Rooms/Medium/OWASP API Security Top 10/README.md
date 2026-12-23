# OWASP API Security Top 10

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why is a legitimate profile response still a privacy risk?**

## Evidence review

1. Compare the caller’s allowed profile fields with the actual returned property names. Keep values redacted. Object ownership and individual field visibility are separate questions.
2. Trace internal fields through the database model and response serializer. Review writable fields separately because hiding an output field does not automatically prevent updates.

## Object access versus field access

> **Illustrative evidence** · An API correctly returns the caller’s own profile but also includes an internal risk score.

1. Compare the API response keys with the published schema for the caller’s role. Record unexpected fields without copying their actual values.
2. Trace the internal risk score from the database model to the response serializer. Returning an entire internal object can expose additional properties.
3. Check the write schema separately. A field excluded from responses may still be accepted during updates unless input validation also limits it.

**Interpretation** — The owner may receive their profile while the risk score stays internal. A response-schema test should fail if that property appears again.

## Assessment

> **Potential impact** · An API can reveal internal assessments to the correct record owner or accept changes to internal state.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use explicit role-specific response models and separate input schemas for permitted updates. |

## Retest

Check exact response keys for each role. Verify attempts to provide undeclared fields are rejected by the validation fixtures without changing stored values.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Overview

Use the room to connect API assessment evidence to the OWASP API Security risks. Focus on authentication and authorization, object and property access, resource limits, sensitive business flows, and configuration. The room’s examples and version determine which risk labels are expected; check its task text before using a category name.

## Tools and setup

- Browser Developer Tools to observe API requests.
- Burp Suite Repeater or curl to replay the room’s requests.
- The room’s test accounts, roles, and API target.

## Assessment workflow

1. **Map the API:** record each route, HTTP method, content type, authentication mechanism, object identifier, and response shape encountered in the room.
2. **Establish a baseline:** capture a valid request and response under the provided identity. Keep its session token intact while changing one variable at a time.
3. **Check object-level authorization:** where the task provides multiple objects/accounts, compare access as the authorized user and test only the room’s specified alternate object. Confirm whether the server checks ownership.
4. **Check property-level authorization:** inspect whether fields can be read or changed beyond what the role should permit. Compare the submitted JSON fields and returned properties with the task’s expected permissions.
5. **Check authentication and resource controls:** examine token handling and the room’s examples of rate limits or expensive operations. Record repeat behavior and response evidence instead of treating one error code as proof.
6. **Classify and report:** map the demonstrated behavior to the exact OWASP risk name and version used by the room. Include route, role, object, request, response, impact, and a specific remediation.
7. **Mitigate:** enforce authorization for each object and property on the server, validate schemas, apply appropriate rate limits, protect sensitive business flows, and maintain an API inventory.

## Important distinction

The OWASP API Top 10 is an awareness taxonomy, not a complete penetration-testing checklist. Use the room’s evidence to explain the actual risk and its impact rather than assigning a category based on a label alone.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
