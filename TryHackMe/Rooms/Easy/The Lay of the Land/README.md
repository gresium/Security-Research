# The Lay of the Land

## Room objective
This completed room introduces host and network enumeration from an attacker's perspective. It focuses on gathering enough information to choose the next investigative step, rather than launching tools without a hypothesis.

## Walkthrough
1. **Establish scope and access.** Confirm the assigned host, current user, and available shell. Record the starting privilege level.
2. **Inspect the host.** Gather OS, hostname, users, groups, processes, running services, installed software, and network configuration using native commands.
3. **Inspect the network.** Identify local interfaces, routes, DNS configuration, listening ports, and reachable neighboring services as permitted.
4. **Search for useful context.** Review environment variables, accessible configuration files, scheduled tasks, and application directories. Protect secrets found in the lab.
5. **Prioritize leads.** For each observation, state why it may matter and what safe check could confirm it. Avoid collecting unrelated files or scanning out of scope.
6. **Write an enumeration record.** Record command, output, interpretation, confidence, and next step. Separate confirmed facts from hypotheses.

## Security perspective
The same information helps defenders harden systems. Remove unnecessary services, restrict privileges, protect configuration secrets, and monitor unusual enumeration activity.

## Enumeration record
Start with current user, groups, hostname, OS, network interfaces, routes, listening services, processes, and installed software. Then inspect likely security-relevant files and scheduled tasks using the permissions available. For each command, note why it is relevant and what output supports the next step. Avoid dumping unrelated files or credentials. Separate confirmed weaknesses from leads and stop at the room objective. The same inventory helps defenders identify unnecessary services and excessive permissions.

## Practical analysis workflow

Treat each scenario as a small risk assessment. Identify the asset, the actor, the action, and the security property at stake; then map the evidence to confidentiality, integrity, or availability. Distinguish a weakness from a threat and from the resulting business impact. State assumptions explicitly instead of treating every risk as equally likely.

For each proposed control, name who owns it, how it reduces likelihood or impact, and what evidence would show that it works. Prefer layered controls: prevention, detection, response, and recovery. In a real assessment, record scope and authorization before testing, preserve evidence, and avoid collecting personal data that is not needed.
