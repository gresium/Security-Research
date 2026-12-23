# Putting It All Together

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does a page load with no styling?**

## Evidence review

1. Select the document in Network and record the URL after redirects. Relative paths resolve against the effective base URL, which can change after navigation.
2. Select the stylesheet. Compare its hostname, response type and body with the browser console. A sign-in document returned as HTML can have a successful status and still fail as CSS.

## Locating a page-load failure

> **Illustrative evidence** · Document 200 text/html · stylesheet 200 text/html · expected text/css

1. Reload with the browser Network panel open and select CSS. Check the request URL first to confirm which stylesheet the page wanted.
2. Inspect Content-Type and the first lines in Response. A login page can return 200 while containing no usable stylesheet.
3. Review the redirect chain and the browser console. Compare the final URL with the stylesheet location in the original HTML.

**Interpretation** — The browser received HTML where CSS was expected. If the body really is CSS, investigate the server’s MIME configuration before editing the stylesheet.

## Assessment

> **Potential impact** · A simple status check may report an available site while the controls are unusable.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Fix the asset route and MIME type without weakening the access policy on private documents. |

## Retest

Reload with an empty cache. Verify resource type, body and rendered controls plus continued protection of private content.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed consolidation room connects the pre-security foundations: computer components, operating systems, binary/data representation, networks, protocols, and web communication. The goal is to explain an end-to-end system rather than memorize isolated definitions.

## Integrated walkthrough
1. **Start with the user and device.** Identify the client computer, its OS, and the application the user runs. Explain how CPU, memory, and storage support that application.
2. **Trace the destination.** Parse the URL, resolve its hostname with DNS, identify the server address and port, and determine whether the client uses TCP and TLS.
3. **Follow the web request.** Describe the HTTP method, path, headers, optional body, and any session cookie. The server receives the request, applies application logic, may query a database, and returns a response.
4. **Interpret the result.** Use HTTP status and response content to distinguish successful processing, redirect, client error, and server error. The browser may then request additional assets.
5. **Connect data formats.** Explain how text becomes bytes and how binary/hex representations may appear in protocols or logs. Do not confuse Base64 with encryption.
6. **Apply a security lens.** Identify assets, trust boundaries, authentication and authorization checks, confidentiality/integrity/availability goals, and possible points of failure.
7. **Write a compact explanation.** For the room's scenario, describe the sequence in order and use evidence from each layer to support the conclusion.

## Takeaway
Security analysis becomes more reliable when each observation is assigned to the right layer: device/OS, DNS/network, transport, HTTP, application, or data. A failure at one layer can resemble a failure at another, so verify each step.

## End-to-end example
When a browser opens an HTTPS site, first parse the URL and resolve its hostname through DNS. The client connects to the destination IP/port, negotiates TLS, and sends an HTTP request. The web server routes it to application logic, which may query a database; the response returns to the browser and may trigger more requests for scripts, images, or APIs. At each stage ask what can be observed, who is trusted, and what evidence confirms the transition. If the page fails, determine whether the issue is name resolution, transport, TLS validation, HTTP status, application logic, or client rendering.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
