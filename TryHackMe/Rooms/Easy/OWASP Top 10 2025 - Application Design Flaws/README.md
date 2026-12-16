# OWASP Top 10 2025 - Application Design Flaws

## Room overview

The second OWASP Top 10 2025 room focuses on security weaknesses created by application architecture and design decisions. It teaches learners to identify missing trust boundaries and controls before implementation details obscure the root cause.

## Tools and concepts

Room scenarios, browser, architecture or data-flow notes; Burp Suite if the exercise includes a running application

## Workflow

1. Identify assets, actors, entry points, trust boundaries, and security assumptions in each scenario.
2. Trace sensitive data and privileged actions across components; mark where a control should be enforced.
3. Compare the design against least privilege, secure defaults, separation of duties, and defence in depth.
4. Validate the suspected flaw with the supplied scenario or application evidence without exceeding the lab scope.
5. Propose a design-level fix and describe how a test or review could prevent regression.

## Notes to capture

- Target or scenario and the scope of the exercise.
- Commands, requests, or configuration changes used, with relevant output.
- Evidence supporting each conclusion and any assumptions or limitations.
- Security impact, practical remediation, and lessons to revisit.

## Safety and scope

Perform the practical steps only against the room-provided systems and data. Treat the notes as a record of the lab workflow, not as permission to test other targets.
