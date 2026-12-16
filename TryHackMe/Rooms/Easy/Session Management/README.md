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