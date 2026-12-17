# Include

## Room objective
This completed web challenge investigates unsafe server-side file inclusion. The task flow is to identify a user-controlled page/file parameter, establish how it maps to server-side files, and follow the room's increasingly impactful inclusion techniques in the assigned application.

## Tools
Browser, Burp Suite Proxy/Repeater, the room target, and Linux text utilities for inspecting returned content.

## Walkthrough

### 1. Find the inclusion point
Browse the application and note requests whose parameter changes which page or content is displayed. Capture a normal request in Burp and replay it unchanged as the baseline.

### 2. Confirm file selection
Change only the candidate parameter to another benign value allowed by the room. Compare response content and errors. Determine whether the server uses a fixed mapping or concatenates user input into a filesystem path.

### 3. Test traversal/inclusion
Follow the room's path traversal task. Track the requested path and the server's response, accounting for URL encoding and path normalization. Use only the exact targets described by the lab; do not probe the host filesystem broadly.

### 4. Follow the room's PHP-specific steps
When the task introduces PHP wrappers or log/session-file techniques, first identify what data is included and how the wrapper changes interpretation. Reproduce the documented request in Repeater and save the response that demonstrates the effect.

### 5. Verify impact and stop
Show the minimum evidence requested by the room. Explain whether the result is file disclosure or code execution; do not claim execution when the response only reveals file contents.

## Root cause and defense
The application lets untrusted input select a server-side resource. Replace raw paths with server-side allowlisted identifiers, canonicalize and constrain any required path to a fixed directory, and prevent executable content from being included. Logging and permission limits reduce impact but do not fix the unsafe design.

## When a missing template returns success

**Practice scenario** · The application displays its normal header and footer but the central panel is empty.

1. Compare the initial HTML response with the live DOM. An empty panel in both views suggests a different failure from content removed after page load.
2. Use the request ID to find the server’s template selection and render result. Separate template lookup failures from data queries returning zero rows.
3. Compare the expected template identifier with the application’s approved mapping. Review the configured fallback and its error logging.

**How to verify** · A 200 status confirms delivery of the outer page. A missing-template event explains a blank panel only when it belongs to that same request.

[Back to Medium rooms](../README.md)
