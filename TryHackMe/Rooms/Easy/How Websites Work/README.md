# How Websites Work

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Where does a displayed price originate?**

## Evidence review

1. Open Network before reloading the lesson page. Select the initial document and search its Response for the price element. Compare it with the live Elements view.
2. Inspect Fetch/XHR responses and the Initiator column. A numeric response such as 12.5 may appear as CHF 12.50 after formatting. Trace the number separately from its presentation.

## Room objective
This completed room follows a browser request through DNS, network transport, web servers, application logic, and the response rendered to the user. It distinguishes static and dynamic content and introduces the infrastructure behind modern websites.

## Request walkthrough
1. **Start with a URL.** Separate scheme, hostname, port, path, query string, and fragment. The browser uses the scheme to choose a protocol and the hostname to locate a server.
2. **Resolve the name.** DNS translates a hostname into an IP address. A browser may use cached results, so name resolution and the subsequent network connection are separate steps.
3. **Establish transport and security.** The client connects to the server's address and port. HTTPS adds TLS to protect confidentiality and integrity in transit and authenticate the server certificate.
4. **Send an HTTP request.** The browser includes a method, path, headers, and possibly a body. Cookies may carry session state. The server processes the request and can call application code or databases.
5. **Receive and render the response.** The server returns a status code, headers, and content. The browser parses HTML and may make additional requests for CSS, JavaScript, images, and APIs.
6. **Distinguish static and dynamic behavior.** Static files can be returned directly; dynamic pages are generated from code and data. A visible page can therefore depend on several services and trust boundaries.
7. **Trace a practical example.** Use the room's browser/developer tools to observe requests, responses, resource hosts, and status codes. Relate each request to the page feature that triggered it.

## Security perspective
Every additional endpoint, dependency, cookie, and API expands the attack surface. Use HTTPS, secure cookies, server-side authorization, input validation, and careful dependency management. A browser interface is not proof that the server enforces a rule.

## Trace a page load in the browser
Open Developer Tools → Network, reload the room page, and inspect the first document request plus the later CSS/JS/API requests. Compare the requested host, path, status, content type, and initiator. If the page redirects, follow the Location header and note whether the hostname changes. A successful HTML response may still depend on an API request that failed. Check cookies on the relevant request and response, but redact values in notes. This end-to-end trace helps separate DNS resolution, connection/TLS, HTTP routing, server-side application logic, and browser rendering instead of treating the page as one operation.

## Where a displayed price comes from

> **Illustrative evidence** · The initial HTML contains an empty price span. A later response contains 12.5.

1. Open the browser’s Network panel before reloading the exercise page. Select the document response and locate the price element to establish the initial state.
2. Select Fetch/XHR and inspect the response containing the price. Compare the numeric value with the text in the Elements panel.
3. Look at the request initiator and locate the rendering function. Formatting 12.5 as CHF 12.50 changes presentation while preserving the amount.

**Interpretation** — If the price already appears in the document response, the server supplied it initially. An empty Fetch/XHR list alone cannot prove there was no JavaScript.

## Assessment

> **Potential impact** · Hiding a field in the interface leaves it readable if the browser already received it.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Filter private fields at the API boundary using the viewer’s permissions. |

## Retest

Compare response fixtures for two roles alongside the rendered page. A restricted field must be absent from the unauthorised response.

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
