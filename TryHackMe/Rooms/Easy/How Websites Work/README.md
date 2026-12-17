# How Websites Work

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

**Practice scenario** · View Source shows an empty price field while the rendered page shows CHF 12.

Compare initial HTML, the Network response and the live DOM. JavaScript may populate the field after the document loads.

**How to verify** · Identify which response supplied 12 and where currency formatting occurred. A screenshot only captures the final display.

[Back to Easy rooms](../README.md)
