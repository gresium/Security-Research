# Net Sec Challenge

## Room objective
This completed challenge applies foundational network-security concepts through a set of practical questions. It reinforces host discovery, port and service interpretation, protocol knowledge, and safe use of command-line tools.

## Challenge workflow
1. **Read each prompt carefully.** Determine whether it asks for a host, port, protocol, service, or output value. Use the expected format exactly.
2. **Establish target reachability.** Confirm the assigned machine and network context. If ICMP fails, continue with the room's permitted service checks.
3. **Enumerate methodically.** Use Nmap or the room-specified utility with a targeted scan first; expand only when the task requires it. Save results and correlate open ports with service versions.
4. **Inspect protocol behavior.** Use the appropriate client or packet capture to verify what the service returns. A port number alone does not prove service identity.
5. **Answer from evidence.** Match the requested detail to the scan or response, and distinguish a filtered port from a closed one.
6. **Review missed questions.** Identify whether the error came from a misunderstood protocol, wrong scan option, target setup, or answer formatting.

## Notes
Keep a compact table of question, tool, command, relevant output, and answer rationale. Do not run broad or aggressive scans beyond the lab scope.

## Challenge-solving method
For each prompt, determine whether it asks for a subnet, address, port, protocol, or service. Recalculate CIDR range boundaries before scanning. Save Nmap or packet outputs and distinguish no response from closed/filtered. When a protocol question is involved, confirm the application exchange instead of relying on a conventional port. For wrong answers, identify whether the issue was target setup, command syntax, output interpretation, or answer formatting.

## Practical analysis workflow

Treat each scenario as a small risk assessment. Identify the asset, the actor, the action, and the security property at stake; then map the evidence to confidentiality, integrity, or availability. Distinguish a weakness from a threat and from the resulting business impact. State assumptions explicitly instead of treating every risk as equally likely.

For each proposed control, name who owns it, how it reduces likelihood or impact, and what evidence would show that it works. Prefer layered controls: prevention, detection, response, and recovery. In a real assessment, record scope and authorization before testing, preserve evidence, and avoid collecting personal data that is not needed.
