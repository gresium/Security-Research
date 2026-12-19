# IDOR

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Does invoice access follow ownership or only a role label?**

## Evidence review

1. Start with the exercise’s ownership record. Write the object ID, owner and allowed operations on one line. Distinguish delegated access from ordinary customer membership.
2. Compare the application’s unit-test decisions with that ownership map. Check both returned fields and side effects. Hiding an invoice link says nothing about the server’s decision.

## Ownership and role are different checks

> **Illustrative evidence** · Alice and Bea are both customers. Invoice 17 belongs to Bea.

1. Draw three rows for Bea, Alice and an anonymous visitor. Add columns for authenticated identity, relationship to invoice 17 and permitted action.
2. Populate ownership from the invoice record. Both customers have the same role, so role membership cannot distinguish the two rows.
3. Compare the expected decisions with the application’s authorisation tests. On denial, inspect the response schema for invoice fields because a generic error should reveal none.

**Interpretation** — Only Bea receives the invoice in this model. If Alice has delegated access, include its scope and expiry before revising the expected decision.

## Assessment

> **Potential impact** · A customer role shared by unrelated users can expose invoices across accounts when ownership is omitted.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Scope data access to permitted objects and evaluate each action against the current principal. |

## Retest

Cover owner, unrelated customer, expired delegate and anonymous identities. Denied results must include no invoice data.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room demonstrates insecure direct object references and broken object-level authorization. It tests whether changing an object identifier in an otherwise valid request lets one account read or modify another user's resource.

## Tools
Room web application, two supplied user accounts where available, browser developer tools, and Burp Suite Repeater.

## Walkthrough
1. **Capture an authorized request.** Log in as the first room user and access one of their records. Save the request, including cookie, method, route, and object identifier.
2. **Identify the reference.** Look for IDs in URL paths, query parameters, JSON bodies, or hidden form fields. Note whether the value is sequential, opaque, or user-controlled.
3. **Establish account boundaries.** Use the second lab account or room-provided data to learn which object belongs to whom. Do not guess based only on an ID format.
4. **Change one identifier.** Replay the request in Repeater with a different in-scope object's ID. Compare response status and body. Test read and write operations separately.
5. **Confirm authorization failure.** Verify that the server returns another user's data or accepts an unauthorized change. Ensure the behavior is not public data or a deliberate shared resource.
6. **Document impact and remediation.** State the affected object and privilege boundary. Recommend server-side ownership checks on every operation, deny-by-default authorization, and tests covering cross-user access.

## Key distinction
An unpredictable ID can reduce guessing but does not replace authorization. The server must verify that the authenticated user is allowed to access that object.

## Test object ownership
Use two room accounts to establish which record belongs to each user. Capture account A's legitimate read/update request, then substitute account B's object ID without changing A's session. Check read and write actions separately; access to a public object does not prove IDOR. Record the owner, requested object, response, and action accepted. The fix must authorize the current principal against the requested object server-side, even if IDs are random or hidden in the UI.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
