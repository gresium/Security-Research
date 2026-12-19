# CSRF Introduction

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Did the account owner intend the state change?**

## Evidence review

1. Identify the operation that changes stored data in the saved transaction. Separate automatically supplied browser credentials from explicit confirmation of the action.
2. Read the application’s recorded origin and anti-forgery validation results. Compare them with the database revision. A denied response after a committed write would be too late.

## Did the browser supply authority automatically?

> **Illustrative evidence** · A profile change arrives with a valid session cookie from an unexpected origin.

1. In the saved change event identify the authenticated principal and how the browser supplied credentials. Cookies can accompany a request automatically.
2. Compare the recorded Origin with the application’s trusted origins, including scheme and port. Check the server’s anti-forgery validation result separately.
3. Match the request ID to the database audit entry. A received request and a committed change are separate events.

**Interpretation** — A rejection should leave the profile unchanged. If the decision says denied but the revision changed, compare transaction IDs to exclude a concurrent edit.

## Assessment

> **Potential impact** · An unintended action could change account settings under a genuine signed-in identity.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Require appropriate anti-forgery validation before state changes and use suitable cookie restrictions. |

## Retest

Run the framework’s valid and rejected form fixtures. Confirm unchanged data and no queued work for rejected cases.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces cross-site request forgery: an attacker causes a victim's authenticated browser to send an unwanted state-changing request. It focuses on browser credentials, request structure, and defenses.

## Tools
Browser, developer tools, and Burp Suite to inspect the room's request and cookie behavior.

## Walkthrough
1. **Identify the state-changing action.** Capture the normal request used to change a setting or perform the room's action. Record method, parameters, session cookie, and any anti-CSRF token.
2. **Understand the browser context.** Browsers may attach cookies automatically to requests. CSRF is possible when the application trusts that cookie without verifying that the request was intentionally initiated from its own interface.
3. **Inspect the defense.** Determine whether the room uses a token, SameSite cookie attribute, Origin/Referer check, or re-authentication. Test the room's demonstrated missing or weak control.
4. **Reproduce in the lab.** Follow the room's controlled proof-of-concept flow and observe whether the victim session performs the state change. Avoid using a real account or external site.
5. **Differentiate CSRF from XSS.** CSRF abuses a browser's authenticated request; XSS executes script in the trusted origin. They can combine, but they are distinct vulnerabilities.
6. **Recommend layered fixes.** Use unpredictable per-session or per-request tokens, SameSite cookies, origin validation, and avoid state changes over GET. Re-authenticate for sensitive operations.

## Evidence
Record the request, browser credential behavior, missing/accepted defense, and resulting state change. A request that merely loads a page does not prove a CSRF impact.

## Examine token and browser behavior
Capture a normal state-changing request and identify which credentials the browser attaches automatically. Check whether the request includes a CSRF token, whether it is bound to the session, and how the server rejects a missing or invalid token. In the room's proof, compare the victim-session action with a same-site legitimate action and verify the final state change. Do not confuse a cross-origin read restriction with request prevention; CSRF defenses must prevent unauthorized state changes.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
