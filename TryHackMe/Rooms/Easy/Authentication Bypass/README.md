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