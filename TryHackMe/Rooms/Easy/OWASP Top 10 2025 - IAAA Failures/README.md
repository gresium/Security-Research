# OWASP Top 10 2025 - IAAA Failures

## Room overview

The first OWASP Top 10 2025 learning room examines identification, authentication, authorization, and accountability failures. It focuses on how identity and access-control weaknesses create exploitable paths and how to recognize safer design.

## Tools and concepts

Room-provided web application, browser, Burp Suite where HTTP requests need inspection

## Workflow

1. Map the user roles, login flow, session behavior, and actions available to each identity.
2. Test authentication and authorization separately: a valid login does not prove a user is allowed to perform every action.
3. Inspect object identifiers and role-sensitive requests for access-control gaps using only the room accounts and data.
4. Review accountability evidence such as audit events and determine whether sensitive actions can be attributed.
5. For each finding, record preconditions, impact, evidence, and a control such as server-side authorization checks or secure session handling.

## Notes to capture

- Target or scenario and the scope of the exercise.
- Commands, requests, or configuration changes used, with relevant output.
- Evidence supporting each conclusion and any assumptions or limitations.
- Security impact, practical remediation, and lessons to revisit.

## Safety and scope

Perform the practical steps only against the room-provided systems and data. Treat the notes as a record of the lab workflow, not as permission to test other targets.
