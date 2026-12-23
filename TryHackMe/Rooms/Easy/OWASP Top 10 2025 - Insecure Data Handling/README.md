# OWASP Top 10 2025: Insecure Data Handling

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Where does private form data survive a failed request?**

## Evidence review

1. Trace one synthetic marker through parsing, validation, exception creation, logging and the response. A generic browser error can coexist with a complete copy in server logs.
2. Compare the structured event, error collector and trace export. Redaction in a dashboard does not remove data already stored upstream.

## Sensitive data in a validation error

> **Illustrative evidence** · A failed request returns a generic message but the application log stores the entire submitted form.

1. Choose a synthetic marker for a sensitive field in the application’s validation fixture. A fake value can be searched safely across test outputs.
2. Follow the validation failure through the response serializer, exception handler and structured logger. Each component can create another copy.
3. Inspect the collected test logs, error reports and trace exports. Confirm the marker is absent while the request ID and error category remain.

**Interpretation** — A generic browser message protects only that response. If the marker remains in logs, redact it before serialisation and verify the exported copy again.

## Assessment

> **Potential impact** · Sensitive fields may reach a wider support audience and be retained beyond the intended period.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Exclude private values before serialising diagnostic events. Keep a correlation ID and safe error category. |

## Retest

Review a failed test request across every destination. The marker must be absent and the failure must remain traceable.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room summary

This completed room covers three OWASP Top 10 2025 categories tied to application behavior and user input: A04 Cryptographic Failures, A05 Injection, and A08 Software or Data Integrity Failures. It combines explanations with practical exploitation in the supplied VM.

## Tools and setup

Start the practical machine and connect from the AttackBox or a VPN-connected test machine. Use a browser and Burp Suite to capture requests, replay controlled changes, and compare responses. Keep all testing within the room application.

## Walkthrough

### 1. A04: Cryptographic Failures

Identify what data is sensitive and where it is transmitted or stored. Check whether the practical reveals weak or missing protection, unsafe handling of secrets, or inappropriate reliance on encryption alone. Explain the relevant data exposure and recommend modern cryptography, secure key management, and minimization of sensitive data.

### 2. A05: Injection

Map user-controlled input to the server-side operation that consumes it. Capture the normal request, establish a baseline response, and alter one field at a time. Determine whether input is interpreted as data or changes the structure of the downstream query or command. Verify the effect through the application's response and stop at the minimum proof needed.

### 3. A08: Software or Data Integrity Failures

Inspect how the application trusts updates, serialized data, dependencies, or other input whose integrity matters. Determine whether authenticity and integrity are verified before the data is used. Document how tampering could alter behavior or deliver an untrusted component.

### 4. Write up each practical

For each category, record the vulnerable input or trust boundary, the baseline and changed behavior, the resulting impact, and the control that would prevent it. Separate input validation, output encoding, cryptographic protection, and integrity verification; each addresses a different failure mode.

## Remediation themes

Use parameterized queries and safe APIs for injection prevention. Protect data in transit and at rest with well-managed cryptography. Verify software and data provenance, signatures, and integrity before use. Apply defense in depth and retest the same practical path after mitigation.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
