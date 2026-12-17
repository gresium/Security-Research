# Session Management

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

## Practical analysis workflow

Run the room's enumeration steps first and record the exposed services and versions. For each candidate weakness, connect the observed service to the room's stated vulnerability, verify prerequisites, and keep the exploit directed at the assigned machine. Capture the proof of initial access separately from proof of elevated access; they answer different questions.

Use the minimum commands needed to establish impact. Record the account context, relevant process or file evidence, and the cleanup or reset state. In a defensive summary, include the root cause, the vulnerable configuration, patch or mitigation, and a way to validate the fix without repeating the exploit.
