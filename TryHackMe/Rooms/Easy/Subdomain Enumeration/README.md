# Subdomain Enumeration

## Room objective
This completed reconnaissance room discovers subdomains associated with a target and explains how each can add web applications, infrastructure, or development environments to the attack surface.

## Tools and sources
Passive DNS and certificate-transparency sources, search engines, DNS resolvers, and active brute-force tools supplied by the room. Keep passive and active findings separate.

## Workflow
1. **Set the root domain and scope.** Confirm the exact authorized domain and whether wildcard subdomains are in scope.
2. **Collect passive candidates.** Search public DNS, certificates, and indexed references. Save the source and timestamp for every candidate.
3. **Resolve and validate.** Query DNS for each name and record A/AAAA/CNAME results. A DNS record can be stale or point to shared infrastructure, so confirm that the host responds as part of the target.
4. **Run controlled wordlist enumeration if authorized.** Use the room's tool and a reasonable rate. Watch for wildcard DNS that returns the same response for arbitrary names.
5. **Compare web services.** For live names, inspect titles, redirects, certificates, and technologies. Avoid assuming all subdomains share the same owner or security posture without evidence.
6. **Prioritize discoveries.** Look for forgotten staging, development, or administrative services, then report only verified, in-scope assets.

## Evidence
Keep candidate name, discovery source, resolution, HTTP response, and confidence. Subdomain enumeration is asset discovery, not authorization to attack every resolved host.

## Validate candidate subdomains
Resolve candidates and record A/AAAA/CNAME data, then request the site with the correct Host header or hostname. A DNS answer alone does not prove the web service belongs to the target. Check for wildcard DNS by resolving a random name, and compare its response with discovered names. Note certificate names and redirects, but treat them as evidence to correlate. Keep passive and active discoveries labeled separately and do not test out-of-scope third parties.

## Practical analysis workflow

Map the AI feature's inputs, model or retrieval components, tools, and outputs before testing. Identify where untrusted text enters, which permissions the model receives, and what sensitive data or actions are reachable. Use the room's supplied examples to test one failure mode at a time, then document the prompt, system behavior, and impact.

Assess both model behavior and the surrounding application controls. A refusal alone is not a security boundary; enforce authorization in deterministic code, scope tool permissions to the task, validate outputs before execution, and log tool calls. For every finding, state a practical mitigation and a regression test that demonstrates the blocked behavior.
