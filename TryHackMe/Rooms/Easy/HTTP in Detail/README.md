# HTTP in Detail

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which HTTP status belongs to the original save?**

## Evidence review

1. Enable Preserve log before saving through the normal form. Select the original submission and record method, path, content type and status. Keep field values private.
2. Compare the response Location with the next request URL. Check the saved field through a fresh ordinary view. A redirect and durable storage answer different questions.

## Room objective
This completed protocol room examines the structure of HTTP requests and responses, methods, status codes, headers, cookies, and how web clients and servers exchange data.

## Practical analysis workflow
1. **Capture a request.** Use the room's browser developer tools or Burp Proxy. Record method, path, query parameters, headers, cookies, and body. Do not omit the Host header or content type when reproducing a request.
2. **Read the response.** Separate status line, headers, and body. A 2xx indicates a successful response class, 3xx a redirect, 4xx a client-side issue, and 5xx a server-side failure; inspect the exact code and context.
3. **Compare methods.** GET typically retrieves data; POST submits data; PUT/PATCH update; DELETE requests removal. Actual behavior depends on server implementation, so test in the room rather than assuming a method is safe.
4. **Inspect headers.** Review Host, User-Agent, Accept, Content-Type, Authorization, Cache-Control, and security headers. Headers affect routing, content interpretation, caching, and browser protections.
5. **Understand cookies.** Track Set-Cookie in a response and Cookie in later requests. Note Secure, HttpOnly, SameSite, expiration, and scope attributes; a cookie often represents a session but should not be treated as authorization by itself.
6. **Replay carefully.** Send the captured request to Repeater and change one element at a time. Compare server status, response length, redirects, and body to understand the effect.
7. **Relate HTTP to HTTPS.** TLS protects transport; it does not correct insecure application logic or authorization.

## Evidence to record
Include the raw request/response relevant to the task, redacting tokens and personal data. Explain which protocol element answered each question and how the result would matter in a security review.

## Request/response reading checklist
For each captured exchange, start at the request line, then inspect Host, method, path/query, Cookie, Content-Type, and body. In the response, record status, Location (if redirected), Set-Cookie, Content-Type, and relevant body content. Compare GET and POST behavior using the room's examples; parameters in a body are still attacker-controlled input. A 302 may lead to a 200 page, while a 200 response can contain an application-level error. When testing in Repeater, change a single header or parameter and compare both response content and status. Remove authorization headers and session cookies from exported notes.

## Following a redirect

> **Illustrative evidence** · POST /profile → 303 Location /account · GET /account → 200

1. Enable Preserve log in the Network panel before the normal form submission. Otherwise navigation may clear the first request.
2. Select the POST row and inspect Response Headers → Location. This identifies where the browser was directed.
3. Select the following document row and compare its method and request URL with the Location value. Check whether it came from cache.

**Interpretation** — The POST returned 303 and the GET returned 200. If asked for the submission status, use the first row even though the final page looks successful.

## Assessment

> **Potential impact** · A success screen can conceal a failed update, leaving users to act on stale information.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Display success only after the write commits. Preserve validation feedback through navigation. |

## Retest

Compare valid and rejected submissions. Verify the first response and the value returned on a fresh read.

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
