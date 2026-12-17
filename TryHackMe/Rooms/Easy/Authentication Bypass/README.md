# Authentication Bypass

## Room objective
This completed web-security room examines weaknesses that let an unauthenticated or lower-privileged user reach protected functionality. It distinguishes authentication (who are you?) from authorization (what may you do?).

## Tools
Browser, developer tools, and Burp Suite Proxy/Repeater for capturing and replaying the room's HTTP requests.

## Walkthrough
1. **Establish a normal baseline.** Test the public page, a valid login, and a failed login. Record status codes, redirects, response bodies, and cookies.
2. **Map the authentication flow.** Identify login endpoints, session cookie creation, logout, password reset, and any client-side checks. Determine which server request actually establishes the session.
3. **Inspect access control.** Request a protected page without a cookie, then with a low-privilege session. Change one parameter at a time and verify whether the server checks identity and role on each request.
4. **Test the room's bypass cases.** Follow the specific logic flaw demonstrated by the task—such as trusting a client-controlled value, weak session handling, or an incomplete server-side check. Use Repeater to replay the request and compare with the baseline.
5. **Confirm impact.** Verify access to the protected resource through a fresh request, not merely a visible page state. Record which check failed and what data/action became available.
6. **Recommend a fix.** Enforce authentication and authorization server-side, bind session state securely, invalidate sessions appropriately, and avoid using client-controlled role or identity values.

## Notes
Do not conflate a login error difference with a bypass. Keep the raw request, changed field, response evidence, and effective privilege level.

## Prove the bypass precisely
Capture the unauthenticated request to a protected function, then the same request after a valid login. Compare cookie/session state and server responses. In Repeater, change one client-controlled field or omit one expected check at a time following the room's hint. Verify access with a fresh protected request and establish the role/data reached. A different error message is not enough. Record the flawed server assumption and the authorization check that should have been enforced on every request.

## An apparent login success

**Practice scenario** · A failed login and a successful login both return 302.

1. Place the two saved login responses side by side. Read Location before looking at body length because both responses redirect.
2. Locate the corresponding identity-provider events using the request IDs. Compare whether each event issued an authenticated principal or anonymous state.
3. Match the next access decision to that principal. An application can set a cookie even for a visitor who never signed in.

**How to verify** · A redirect to sign-in plus an anonymous access decision indicates failure. If the server event is missing, the redirect alone is inconclusive.

[Back to Easy rooms](../README.md)
