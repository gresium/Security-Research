# Active Reconnaissance

## Room objective
This completed room introduces direct interaction with an authorized target to discover reachable hosts, services, web technologies, and exposed resources. It contrasts active probing with passive research and shows why network position affects results.

## Tools
Browser developer tools, `ping`, `traceroute`/`tracert`, `telnet` or `nc` for connectivity checks, technology profilers, and the room's target environment.

## Workflow
1. **Confirm scope and address.** Use the room's assigned IP/domain and permitted rate. Record your vantage point; VPN/AttackBox and local networks can observe different routes and filters.
2. **Check basic reachability.** Try ICMP where allowed, but do not infer that a host is down when ping fails. Use the room's approved TCP checks for a known service if needed.
3. **Trace network path.** Run the appropriate traceroute command and interpret hops as routing evidence; firewalls may suppress responses.
4. **Inspect the web application.** Browse normal pages, inspect requests and responses, review cookies and storage, and identify technologies from server/client behavior. A browser plugin's fingerprint is a lead, not definitive proof.
5. **Test discovered services carefully.** Connect only to ports in scope and collect banners or responses with minimal requests. Do not run intrusive checks unless the exercise explicitly permits them.
6. **Correlate and report.** Distinguish observed services from inferred technologies, note timestamps, and preserve command output.

## Safety
Active reconnaissance generates traffic and may affect systems. Keep scans targeted, use the room's provided host, and stop if the target does not match the assigned environment.

## Probe carefully and interpret failures
Before a probe, write down the question it answers: is the host reachable, which route is used, what service responds, or what technology is present? Use the assigned IP and a single low-impact test first. Compare ICMP, TCP connection, and browser results; a firewall may drop one probe while allowing another. Keep the source network/vantage point with the output because AttackBox and local network behavior can differ. Stop after the room's evidence is sufficient.

## Practical analysis workflow

Map the AI feature's inputs, model or retrieval components, tools, and outputs before testing. Identify where untrusted text enters, which permissions the model receives, and what sensitive data or actions are reachable. Use the room's supplied examples to test one failure mode at a time, then document the prompt, system behavior, and impact.

Assess both model behavior and the surrounding application controls. A refusal alone is not a security boundary; enforce authorization in deterministic code, scope tool permissions to the task, validate outputs before execution, and log tool calls. For every finding, state a practical mitigation and a regression test that demonstrates the blocked behavior.
