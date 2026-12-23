# Session Management

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How do you tell whether logout actually revoked authority?**

## Evidence review

1. Locate the logout event and anonymised session reference. Record the browser-side expiration and server-side revocation decision separately.
2. Compare the stored record with subsequent authorisation decisions for the same reference. Sessions may remain in storage for auditing after revocation.

## What logout should invalidate

> **Illustrative evidence** · A browser drops its cookie at logout but the session store still lists an active record.

1. Locate the logout event and record its timestamp and anonymised session reference. The browser view alone cannot establish server state.
2. Find the matching record in the session store and inspect revoked_at, expiry and any active-state flag. Retained records can be historical.
3. Compare later server access decisions using that same reference. A new login should be distinguishable from the original session.

**Interpretation** — A denied decision after revocation supports effective logout. A retained row with no further evidence leaves enforcement unconfirmed.

## Assessment

> **Potential impact** · Clearing only local browser state may leave server-side access active longer than the user expects.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Invalidate the relevant authority across all serving instances and retain a revocation timestamp. |

## Retest

Check the session lifecycle tests across replicas. Revoked state must be rejected and a fresh authorised login must be distinct.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room examines how web applications create, maintain, and terminate authenticated sessions. It covers session identifiers, cookies, lifecycle controls, and weaknesses that can permit hijacking or privilege changes.

## Walkthrough
1. **Capture the unauthenticated state.** Record cookies before login, then authenticate with the room account and identify the session cookie or token added.
2. **Inspect cookie attributes.** Check Secure, HttpOnly, SameSite, domain, path, and expiry. Explain which browser risk each attribute reduces.
3. **Test lifecycle behavior.** Observe whether the identifier rotates after login or privilege change, whether logout invalidates it, and what happens after expiry.
4. **Replay controlled requests.** Use Burp Repeater with the room session to compare authenticated and unauthenticated responses. Do not expose the token in shared notes.
5. **Test the room's weakness.** Follow the task's session-fixation, prediction, or invalidation scenario. Confirm impact by requesting the protected function after the relevant session event.
6. **Recommend controls.** Generate unpredictable IDs, rotate on authentication, invalidate server-side on logout, use secure cookie attributes, and apply idle/absolute timeouts.

## Evidence
Record which session state was used, the relevant request sequence, and the server's behavior. A cookie's presence alone does not prove that the session is valid.

## Session lifecycle checks
Record cookies before login, after login, after privilege changes, and after logout. Check whether the session identifier rotates on login and whether a logged-out token still works in a fresh request. Inspect Secure, HttpOnly, SameSite, path, domain, and expiry attributes. In Repeater, replay the room session to distinguish an active session from a stale browser page. The server must invalidate state; deleting a browser cookie alone is not sufficient.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
