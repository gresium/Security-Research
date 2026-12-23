# Net Sec Challenge

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How many services does the saved network report support?**

## Evidence review

1. Identify the question’s unit before counting. A port, a transport endpoint, an application and a physical host are different units.
2. Group the supplied rows by host, transport, port and state. Separate observed protocol evidence from labels assigned by convention. Exclude summary rows from the count.

## Reconciling two service counts

> **Illustrative evidence** · A saved exercise report contains five open TCP ports and two labels for the same application.

1. Copy each row into columns for protocol, port, state and application. Discard summary lines so a listener is not counted twice.
2. Count distinct TCP port numbers labelled open for the specified host. Keep UDP and uncertain states separate.
3. Group the same rows by application identity only when the question asks for applications. Multiple listeners may belong to one application.

**Interpretation** — The report supports five open TCP ports. Two labels alone are insufficient to calculate the number of independent applications.

## Assessment

> **Potential impact** · Double-counting listeners can exaggerate inventory size and misassign ownership.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Define one canonical record per observed endpoint and link each to the owning application. |

## Retest

Compare a service with two listeners and two services sharing an edge. Verify the counts for each unit independently.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
