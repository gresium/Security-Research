# Server-side Template Injection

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

## Template source or template data?

**Practice scenario** · A profile name contains punctuation that resembles template syntax.

A fixed template should render the name as data. Constructing the template source from the name changes what the engine interprets.

**How to verify** · Review where compilation occurs and where values are bound. A regression test should preserve literal text and apply output-context escaping.

[Back to Medium rooms](../README.md)
