# Securing AI Systems

## Room overview

A defensive AI-security room that maps an AI application’s architecture, identifies relevant OWASP LLM risks, and selects controls across data, models, interfaces, and deployment. It emphasizes layered protection rather than relying on a prompt alone.

## Tools and concepts

Room-provided architecture and scenarios, OWASP LLM risk taxonomy, threat-model notes

## Workflow

1. Map the AI system’s users, model, data stores, retrieval sources, tools, APIs, and trust boundaries.
2. Identify which components process untrusted input or have access to sensitive data or consequential actions.
3. Match plausible threats to the relevant LLM risk categories and describe attack preconditions and impact.
4. Choose controls across input handling, retrieval, model access, tool permissions, output review, logging, and incident response.
5. Prioritize mitigations by risk and verify that controls reduce impact even if prompt injection or model misuse succeeds.

## Notes to capture

- Target or scenario and the scope of the exercise.
- Commands, requests, or configuration changes used, with relevant output.
- Evidence supporting each conclusion and any assumptions or limitations.
- Security impact, practical remediation, and lessons to revisit.

## Safety and scope

Perform the practical steps only against the room-provided systems and data. Treat the notes as a record of the lab workflow, not as permission to test other targets.
