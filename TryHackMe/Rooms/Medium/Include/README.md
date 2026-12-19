# Include

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does the page return success with an empty centre panel?**

## Evidence review

1. Compare the initial HTML with the rendered DOM. Identify which sections are static and which depend on the server-side template or a later data request.
2. Correlate the request with the selected template identifier, loader result and data-query count. A valid template containing zero records and a failed include can look identical in a screenshot.

## When a missing template returns success

> **Illustrative evidence** · The application displays its normal header and footer but the central panel is empty.

1. Compare the initial HTML response with the live DOM. An empty panel in both views suggests a different failure from content removed after page load.
2. Use the request ID to find the server’s template selection and render result. Separate template lookup failures from data queries returning zero rows.
3. Compare the expected template identifier with the application’s approved mapping. Review the configured fallback and its error logging.

**Interpretation** — A 200 status confirms delivery of the outer page. A missing-template event explains a blank panel only when it belongs to that same request.

## Assessment

> **Potential impact** · Silent fallback can conceal missing content, while raw template errors can disclose internal filesystem details.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use fixed template mappings and separate internal diagnostics from public messages. Distinguish missing resources from empty results. |

## Retest

Compare successful rendering, a valid empty dataset and a missing template in the test suite. Each should leave a distinct diagnostic record.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
