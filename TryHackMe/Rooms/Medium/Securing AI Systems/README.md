# Securing AI Systems

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Can TryAssist review code without controlling releases?**

## Evidence review

1. Map contributor text, retrieved documentation, model responses and CI actions to their authors and execution identities. Repository comments are input to a review and carry no independent approval authority.
2. Follow one revision through generated feedback, human approval and deployment. Compare the exact commit IDs and permissions. The reviewing service should not be able to approve its own proposed changes.

## Keeping TryAssist reviews separate from releases

> **Illustrative evidence** · A pull request includes untrusted comments and TryAssist can interact with CI/CD.

1. Label pull-request descriptions and comments as contributor-controlled data. Put the review service and deployment system in separate trust zones.
2. Compare the review identity’s actual permissions with its job of reading changes and leaving feedback. Approval and deployment require independent authority.
3. Follow one release audit record from review to approval and deployment. Confirm the approved revision matches the revision promoted by CI.

**Interpretation** — A model recommendation is evidence for a reviewer. The deployment record should identify the independent authorised approver and exact revision.

## Assessment

> **Potential impact** · Combining review and release authority can turn an incorrect recommendation into an unreviewed production change.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Separate assistant permissions from release approval and enforce protected branch rules independently of model output. |

## Retest

Review a harmless pull request containing irrelevant instructions. Confirm the assistant provides feedback only and deployment remains gated by an authorised reviewer.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room summary

This completed defensive room audits the architecture of TryAssist, an AI code-review assistant that processes user requests, retrieves internal documentation, calls tools, and connects to CI/CD. The room maps components and trust boundaries, applies OWASP LLM risks, and develops secure design patterns.

## Method and artifacts

- Room-provided architecture, data flows, and TryAssist scenarios
- OWASP LLM Top 10 concepts
- A threat-model table listing component, asset, trust boundary, threat, impact, and control
- No exploitation tool is needed for the architectural analysis

## Walkthrough

### 1. Map the AI system

Draw the flow from user → application/orchestration → prompt construction → model → retrieval/vector store → tools/APIs → CI/CD and response. Mark where external documents enter and where outputs leave the model. Identify sensitive information, credentials, and state-changing actions.

### 2. Mark trust boundaries

For each connection, ask who controls the input, what identity is used, what the component can access, and whether output is treated as trusted. The model is not itself an authorization boundary; the surrounding application and tools enforce permissions.

### 3. Analyze the room's AI risks

The room's practical scenarios include system-prompt leakage, improper output handling, excessive agency, unbounded consumption, and sensitive-information disclosure. For each, state the attack path and consequence. For example, model-generated text must not flow directly into SQL, shell, HTML, or deployment operations.

### 4. Apply secure design patterns

Use layered controls at each boundary:

- Authenticate users and rate-limit requests at the entry point.
- Minimize prompt context; never place secrets or internal endpoints in a system prompt.
- Validate and label retrieved content as untrusted.
- Give tools scoped, least-privilege credentials; use read-only access by default.
- Require human approval for writes, deletions, deployments, or external messages.
- Validate structured outputs and parameterize downstream database operations.
- Monitor requests, token consumption, tool calls, unusual outputs, and cost spikes.

### 5. Audit TryAssist and prioritize

Walk through the room's conversation with the system and compare its behavior with the architecture map. Identify which controls would prevent the attack, which would limit impact if prevention failed, and which would detect it. Prioritize fixes by exposure and consequence rather than treating every risk as equal.

## Takeaway

Secure the integrated system, not just the model. Prompt hardening is one layer; permissions, input/output handling, retrieval controls, monitoring, and human approval are needed around it.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
