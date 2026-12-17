# Burp Suite: Repeater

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

## Practical analysis workflow

Run the room's enumeration steps first and record the exposed services and versions. For each candidate weakness, connect the observed service to the room's stated vulnerability, verify prerequisites, and keep the exploit directed at the assigned machine. Capture the proof of initial access separately from proof of elevated access; they answer different questions.

Use the minimum commands needed to establish impact. Record the account context, relevant process or file evidence, and the cleanup or reset state. In a defensive summary, include the root cause, the vulnerable configuration, patch or mitigation, and a way to validate the fix without repeating the exploit.
