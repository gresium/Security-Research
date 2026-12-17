# Metasploit: Introduction

## Room objective
This completed room introduces Metasploit's console, module types, search, options, payloads, sessions, and the basic exploit workflow. It teaches how to select and configure a module against an authorized lab target.

## Workflow
1. **Start the lab and console.** Confirm the target address and launch `msfconsole`. Keep the target and handler context clear.
2. **Find a module.** Use `search` with a product, vulnerability, or service. Read the module description and references; do not select by name alone.
3. **Inspect before use.** Run `info` and `show options`. Identify required values such as target host, port, payload, and callback address.
4. **Set and verify options.** Configure only values needed for the room. Use `show options` again and check the target address before executing.
5. **Run the lab module.** Execute the room's chosen exploit and observe whether a session opens. A message that an exploit was launched is not proof of access.
6. **Manage sessions.** Use session listing, interact, background, and close operations as instructed. Keep session IDs straight and avoid leaving unnecessary sessions running.
7. **Document the result.** Record module path, options, payload, session type, and verification step.

## Security notes
Metasploit automates known behavior; it does not validate authorization or applicability for you. Confirm scope and prerequisites, use non-destructive modules, and explain the weakness and remediation rather than reporting only a successful session.

## Module decision checklist
Search for the service/vulnerability, read the module description, and verify affected version and target requirements. Use `show options` and `info`; set target host and callback address only as required. Choose a payload compatible with target architecture and network path. Before `run`, review every required value. Afterward, verify a session opened and check the session's user/privilege. A module's “success” message alone is not proof of control.

## Reading a framework report

**Practice scenario** · An exported lab report lists a module, a target and a completed job.

Completion means the job finished. The result might be an error, an inconclusive check or a confirmed observation.

**How to verify** · Separate the module's purpose, its result message and independent host evidence. Record missing prerequisites as unknown.

[Back to Easy rooms](../README.md)
