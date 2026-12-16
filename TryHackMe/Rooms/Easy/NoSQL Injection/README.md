# NoSQL Injection

## Room overview

A MongoDB-focused walkthrough showing how unsafe query construction can let user input change database logic. It introduces document-based data, operator injection, authentication bypass and data extraction patterns in an intentionally vulnerable application.

## Tools and concepts

Burp Suite Proxy and Repeater, browser, MongoDB query/operator concepts; Intruder for controlled automation

## Workflow

1. Trace the application request and determine where user-controlled input is used in a MongoDB query.
2. Use Burp Repeater to compare ordinary values with structured or operator-like inputs; observe status, response body, and timing changes.
3. Test authentication and data-retrieval behavior incrementally, changing one condition at a time and recording evidence.
4. Use Intruder only for a bounded, room-authorized set of requests after establishing a reliable manual test.
5. Summarize the root cause and recommend strict schema/type validation, safe query construction, and least-privilege database access.

## Notes to capture

- Target or scenario and the scope of the exercise.
- Commands, requests, or configuration changes used, with relevant output.
- Evidence supporting each conclusion and any assumptions or limitations.
- Security impact, practical remediation, and lessons to revisit.

## Safety and scope

Perform the practical steps only against the room-provided systems and data. Treat the notes as a record of the lab workflow, not as permission to test other targets.
