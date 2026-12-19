# Server-side Template Injection

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Is the application rendering a value or compiling it as a template?**

## Evidence review

1. Locate the call that chooses or compiles a template in the supplied source. Identify the origin of the template text separately from the origin of the user’s display name.
2. Follow the value to the render call. Confirm that it remains a data argument. HTML encoding affects the rendered document, while template construction determines what the server interprets earlier.

## Template source or template data?

> **Illustrative evidence** · A profile name contains punctuation that resembles template syntax.

1. Find the template compilation call and the later render call. Write down which argument supplies the template and which supplies the user’s display name.
2. Confirm the template comes from an approved file and the name is bound as a data value. This keeps user text out of the template language.
3. Review a unit test with punctuation in an ordinary display name. Compare rendered text with HTML source because escaping can change representation.

**Interpretation** — The browser should show the intended literal characters. HTML escaping protects the output context while fixed template selection protects compilation.

## Assessment

> **Potential impact** · If user data determines template source, ordinary text can change server-side rendering behaviour.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Keep templates fixed and trusted. Bind user values as data and apply encoding for the intended output context. |

## Retest

Use ordinary names containing punctuation and non-ASCII text. Check literal display, expected HTML escaping and an unchanged template identifier.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room teaches how to identify server-side template evaluation, determine the relevant template engine, and follow the room's proof-of-concept chain safely. The root cause is untrusted input being interpreted as template syntax instead of displayed as data.

## Tools
Browser, Burp Suite Repeater, and the room's template-rendering application.

## Walkthrough

### 1. Locate a candidate input
Find a field reflected into a rendered page, such as a greeting or profile value. Capture a normal request and confirm how the submitted value appears in the response.

### 2. Test for evaluation
Send the room's harmless arithmetic expression in the suspected field. If the server returns the computed result rather than the expression itself, the input is likely evaluated. If it is printed literally, test another context only when the task provides a reason.

### 3. Fingerprint the engine
Use the task's engine-identification expressions and compare output/error behavior. Keep requests small and change one syntax element at a time. Avoid inferring an engine from a generic server error.

### 4. Follow the practical impact chain
Use the room's engine-specific steps only against the attached target. Progress from harmless evaluation to the exact requested proof; inspect the response and stop once the evidence is obtained.

### 5. Document and remediate
Save the original request, test expression, response, engine clue, and impact. Developers should render untrusted values as data, use safe APIs, sandbox templates, and remove unnecessary engine capabilities. Output encoding alone may not prevent template evaluation if the input is evaluated before rendering.

## Scope
Do not reuse payloads on third-party applications. The lab is intentionally vulnerable; production systems require written authorization.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
