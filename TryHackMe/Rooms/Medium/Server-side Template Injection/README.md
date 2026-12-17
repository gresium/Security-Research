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

## Practical analysis workflow

Start by identifying the lab interface, target address, and whether the task uses live traffic or a supplied capture. Establish a normal baseline first. Then vary one factor at a time—destination, protocol, port, flag, or filter—and compare the resulting packets or command output. Preserve the exact command and relevant output so the finding can be repeated.

When a result is unexpected, check name resolution, routing, interface selection, local firewall behavior, and whether the target is reachable before changing scan options. Explain what the evidence proves and what it does not prove: a filtered port does not establish that a service is absent, and a single response is not a complete inventory.
