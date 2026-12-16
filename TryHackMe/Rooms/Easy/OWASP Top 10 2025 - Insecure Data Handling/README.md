# OWASP Top 10 2025 - Insecure Data Handling

## Room overview

The third OWASP Top 10 2025 room examines risks from unsafe data processing and handling. It develops a method for tracing input through an application, identifying missing validation or protection, and matching controls to the data’s sensitivity.

## Tools and concepts

Room-provided application or scenarios, browser, Burp Suite, data-flow notes

## Workflow

1. Classify the data involved and identify where it enters, moves through, is stored, and leaves the system.
2. Trace untrusted input through transformations and sinks; note validation, encoding, access checks, and encryption boundaries.
3. Use the room’s test cases to determine whether malformed or unauthorized data changes application behavior.
4. Distinguish data validation from output encoding and from access control; select each control for its proper purpose.
5. Document impact and recommend controls at the appropriate layer, including safe parsing, validation, encryption, and retention limits.

## Notes to capture

- Target or scenario and the scope of the exercise.
- Commands, requests, or configuration changes used, with relevant output.
- Evidence supporting each conclusion and any assumptions or limitations.
- Security impact, practical remediation, and lessons to revisit.

## Safety and scope

Perform the practical steps only against the room-provided systems and data. Treat the notes as a record of the lab workflow, not as permission to test other targets.
