# LDAP Injection

## Room overview

A web-security lab on how unsafe LDAP query construction can expose or alter directory searches. It progresses from directory structure and search filters to injection fundamentals, exploitation, blind behavior, and automation.

## Tools and concepts

Burp Suite or OWASP ZAP, browser developer tools, LDAP filter syntax, Python or another scripting language for automation

## Workflow

1. Map the application’s login and search behavior; capture requests and identify user-controlled values that may reach directory queries.
2. Learn the target’s LDAP tree, relevant attributes, and filter syntax before changing payloads.
3. Use controlled input variations to test whether special LDAP characters change result sets or authentication behavior.
4. For blind cases, compare response differences systematically and automate only after manual behavior is understood.
5. Explain how parameterized query construction, input handling, and least-privilege directory accounts reduce risk.

## Notes to capture

- Target or scenario and the scope of the exercise.
- Commands, requests, or configuration changes used, with relevant output.
- Evidence supporting each conclusion and any assumptions or limitations.
- Security impact, practical remediation, and lessons to revisit.

## Safety and scope

Perform the practical steps only against the room-provided systems and data. Treat the notes as a record of the lab workflow, not as permission to test other targets.
