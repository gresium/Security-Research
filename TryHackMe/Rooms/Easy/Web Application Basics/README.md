# Web Application Basics

## Room objective
This completed room covers how web applications are structured and how browsers communicate with them. Tasks build understanding of URLs, requests, responses, methods, status codes, headers, and the application components behind a page.

## Walkthrough
1. **Parse a URL.** Identify scheme, hostname, port, path, query, and fragment. Note that a fragment is handled by the browser and is not normally sent in the HTTP request.
2. **Trace a request.** Use browser developer tools to inspect method, path, headers, cookies, and body. Relate each request to an action such as navigation, form submission, or API call.
3. **Interpret the response.** Read status, headers, and returned content. Follow redirects and distinguish a successful HTTP response from a successful application operation.
4. **Understand methods and data.** GET commonly retrieves; POST commonly submits. Query parameters and bodies can both carry user input; neither is inherently safe.
5. **Identify application components.** A web app may use a browser frontend, web server, application server, API, and database. A page can trigger multiple requests to different components.
6. **Connect to security.** Client-side validation improves usability but can be bypassed; the server must enforce validation, authentication, and authorization. HTTPS protects transport, not application logic.

## Notes
For each room example, preserve one request/response pair and annotate what each important field does. This gives a foundation for later Burp and vulnerability rooms.

## Practical request tracing
Use Developer Tools Network to capture page navigation, form submission, and API calls. For each, record method, path, query/body, cookies, status, and content type. Trace where a user-controlled value enters and whether the server validates it. Confirm that client-side checks can be bypassed by replaying a room request, and note which server-side control is responsible. Distinguish a browser-rendering issue from an HTTP or application error.

## Practical analysis workflow

Treat each scenario as a small risk assessment. Identify the asset, the actor, the action, and the security property at stake; then map the evidence to confidentiality, integrity, or availability. Distinguish a weakness from a threat and from the resulting business impact. State assumptions explicitly instead of treating every risk as equally likely.

For each proposed control, name who owns it, how it reduces likelihood or impact, and what evidence would show that it works. Prefer layered controls: prevention, detection, response, and recovery. In a real assessment, record scope and authorization before testing, preserve evidence, and avoid collecting personal data that is not needed.
