# Burp Suite: Repeater

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why did the recorded repeat submission fail?**

## Evidence review

1. Open both stored exchanges side by side. Compare elapsed time, application state, response status and validation messages. Never publish cookies or form secrets.
2. Match each event to the server’s validation decision. Distinguish an already completed operation, consumed form token and expired login. Each has a different lifecycle.

## A repeat request gives a different answer

> **Illustrative evidence** · An original form submission succeeds. The saved copy receives a token error.

1. Open the two saved exchanges and list timestamps, response codes and application messages. Do not compare body lengths in isolation.
2. Check the application’s form-token policy and the session lifecycle events. A form token can expire sooner than the surrounding session.
3. Locate the request validation decision in server logs. Separate an already-consumed token from an expired session.

**Interpretation** — A consumed-token message supports single-use handling. Without validation logs the observed difference cannot isolate the exact cause.

## Assessment

> **Potential impact** · Two requests can look identical while the server state differs, invalidating a conclusion based on status alone.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Make form expiry and duplicate submission outcomes explicit in application logs. |

## Retest

Review the unit fixtures for a fresh form, an already used form and an expired session. Confirm each yields its documented outcome.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room practices capturing an HTTP request and resending controlled variations with Burp Repeater. Repeater is useful for understanding how a server responds when one request component changes.

## Workflow
1. **Configure the browser proxy** to send room traffic through Burp and confirm requests appear in Proxy history.
2. **Select the relevant request** and send it to Repeater. Keep the original request unchanged as a baseline.
3. **Read the request fully:** method, path, query, headers, cookies, content type, and body. Identify which values are controlled by the user.
4. **Change one item at a time.** Modify a parameter, header, or body value and send the request. Compare status, redirect, body, and response length with the baseline.
5. **Follow redirects deliberately.** Decide whether to follow automatically or inspect each response; redirects can hide where the behavior changes.
6. **Keep valid session state.** If authentication expires, recapture a fresh request. Do not mistake a stale cookie for a vulnerability.
7. **Document the finding.** Save the original and modified request and explain the effect of the change.

## Good practice
Repeater is a manual reasoning tool, not an exploit by itself. Use it only against the in-scope lab and avoid including real credentials or tokens in exported notes.

## Reliable request testing
Send a captured in-scope request to Repeater, duplicate the baseline tab, then change one value at a time. Preserve cookies and headers unless they are the subject of the test. Compare status, redirect chain, response body, and length. If the response changes, repeat with a control value to rule out transient behavior. Re-capture after session expiry. Redact cookies and authorization headers when exporting the request.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
