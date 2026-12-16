# Prompt Injection

## Room overview

An AI-security fundamentals room explaining how direct and indirect prompt injection can exploit the way an LLM combines instructions and untrusted content. The practical tasks test a simulated LLM integration and examine how document or tool content can alter intended behavior.

## Tools and concepts

Room-provided LLM simulation, browser, structured prompt notes

## Workflow

1. Identify the system’s intended role, protected information, allowed actions, and the untrusted inputs it processes.
2. Establish baseline responses with benign prompts, then test direct instruction conflicts while changing one element at a time.
3. Test indirect input paths such as supplied documents or retrieved content, and record which source influenced the response.
4. Assess impact without submitting real secrets or using the techniques against third-party systems.
5. Describe layered mitigations: separate trusted instructions from data where possible, constrain tools and permissions, validate inputs and outputs, and monitor behavior.

## Notes to capture

- Target or scenario and the scope of the exercise.
- Commands, requests, or configuration changes used, with relevant output.
- Evidence supporting each conclusion and any assumptions or limitations.
- Security impact, practical remediation, and lessons to revisit.

## Safety and scope

Perform the practical steps only against the room-provided systems and data. Treat the notes as a record of the lab workflow, not as permission to test other targets.
