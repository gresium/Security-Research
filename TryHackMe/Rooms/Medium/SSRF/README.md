# SSRF

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which system retrieved the preview content?**

## Evidence review

1. Distinguish the browser’s request to create a preview from the separate worker job that obtains the content. Capture the job ID, executing service identity and destination policy result.
2. Match the job with the egress proxy transaction. Verify the final destination decision after any redirects. Shared egress addresses alone cannot identify one worker.

## Who fetched the preview?

> **Illustrative evidence** · A user opens a link preview and a remote access log lists the application’s outbound gateway.

1. Open the application preview event and record its job ID. The browser request creates a job that may execute later under a different identity.
2. Find the worker event for that job and compare the destination and time with the egress proxy record. A shared gateway IP is weak attribution on its own.
3. Review how the worker validates destination policy across redirects. The final network destination can differ from the submitted address.

**Interpretation** — A matching job and proxy transaction support server-side retrieval. If only a gateway address is available, keep the initiating process uncertain.

## Assessment

> **Potential impact** · An overly privileged preview service can access network resources unavailable to ordinary users.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Restrict destinations and egress at the worker boundary, reapply policy across redirects and isolate preview processing from private services. |

## Retest

Review approved and rejected destination fixtures in a mocked transport. Confirm rejected decisions make no outbound connection.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective

Use a deliberately vulnerable HRMS web application to understand basic, blind, out-of-band, and time-based Server-Side Request Forgery. The application allows user-controlled URLs to make requests from the server. The lab then demonstrates impact against local/internal resources and a resource-exhaustion scenario, followed by defensive guidance.

## Environment and tools

1. Start the TryHackMe lab machine and wait 2–3 minutes for setup.
2. Add the room machine IP to the AttackBox hosts file as `<MACHINE_IP> hrms.thm` (Linux: `/etc/hosts`; Windows: `C:\Windows\System32\drivers\etc\hosts`).
3. Browse to the application URL shown in the room.
4. Use a browser and, where useful, Burp Suite to inspect the query parameters and response. All requests stay inside this lab.

## Task-by-task workflow

### Task 1 — Introduction

Deploy the VM, configure the hostname, and confirm that the room page loads.

### Task 2 — Anatomy of SSRF

Learn how a server-side request differs from a browser request. The room asks for an OWASP statistic; read the stated weighted-impact value directly from its table rather than using a remembered score from another OWASP edition.

### Task 3 — Types of SSRF: Basic

The HRMS homepage uses a `url` parameter to fetch a local page. Compare the normal request with the task's local-resource example. The room demonstrates that the same feature can expose a local config file. Use the returned lab content to find the HRMS login details and admin URL, then sign in to the lab panel and capture the requested flag.

### Task 4 — Basic SSRF continued: Internal server

After accessing the HRMS dashboard, inspect the employee/training functions identified by the room. The goal is to make the HRMS server request an internal resource that your external client cannot reach directly. Confirm each result in the page response; do not scan unrelated networks.

### Task 5 — Types of SSRF: Blind

The room moves to blind and out-of-band cases where the application does not display the remote response. Use the lab's designated callback/evidence and the supplied server information. For time-based questions, compare response timing only as directed and use the exact values in the room's logs/output.

### Task 6 — Classic example: Crashing the server

The room shows how an SSRF can cause availability impact through an endpoint that fetches a remote resource. Follow the lab's demonstration only against the room VM and stop after the requested observation. The defensive question points to maintaining an allowlist of trusted URLs and sanitising input.

### Tasks 7–8 — Review and conclusion

Follow the remaining task text in the room for the additional exercise/review, then complete the conclusion. For each task, record whether the server returned data directly, whether only an out-of-band signal was available, or whether timing was the evidence.

## How to reason about the evidence

- A response containing fetched internal content is direct SSRF.
- An out-of-band callback can prove the server reached a destination even when the response is hidden.
- A timing difference can be a signal, but repeat and compare the room's baseline before concluding.
- Defenses include strict URL allowlists, validation after DNS resolution, redirect checks, and outbound network restrictions.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
