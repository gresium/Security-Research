# AI Security Threats

## Room objective
This completed room introduces threats created or amplified by AI systems and demonstrates how defenders can use AI safely. It covers AI-assisted phishing, deepfakes, social engineering, and security risks in AI/ML components.

## Walkthrough
1. **Connect the foundations.** Review how training data, algorithms, neural networks, and LLMs influence model behavior. Identify where the system's inputs and outputs come from.
2. **Assess AI-enhanced social engineering.** Examine room examples for personalization, scale, and language quality. Identify the underlying trust manipulation rather than relying on poor grammar as the only clue.
3. **Assess synthetic media.** Evaluate deepfake claims using provenance and independent verification. Visual or audio artifacts alone are not conclusive.
4. **Threat-model AI integration.** Identify sensitive data, user inputs, model endpoints, retrieval sources, tools, and downstream actions. Consider prompt injection, disclosure, poisoning, and misuse.
5. **Use AI defensively.** Apply it to summarize or classify provided artifacts, then validate each claim against evidence. Do not send secrets or let the model take unreviewed actions.
6. **Build mitigations.** Use identity verification, user awareness, content provenance, least privilege, input/output controls, monitoring, and human approval.

## Practical lesson
AI changes the speed and scale of familiar threats and introduces model-specific attack surfaces. Defenses need to cover the whole system, not only the model.

## Threat review checklist
For each room example, identify the AI component, data input, user, output, and downstream action. Distinguish AI-enhanced social engineering (scale/personalization) from model-specific attacks such as prompt injection, data poisoning, or disclosure. Validate synthetic media through provenance and an independent channel rather than visual artifacts alone. For defensive AI use, keep a human reviewer, minimize supplied data, constrain tools, and preserve source evidence for generated conclusions.

## Finding the source of an AI disclosure

**Practice scenario** · A help assistant includes a restricted document title in a reply.

1. Record the restricted title as a redacted document identifier. Match the interaction to a request trace without copying the confidential text.
2. Compare the retrieval results with the caller’s effective permissions at request time. A later permission change could otherwise distort the finding.
3. If the ID was absent from retrieval, check the conversation history and attachments for the same reference. Each source requires a different correction.

**How to verify** · An unauthorised retrieved document points to retrieval filtering. If the source remains unknown, avoid assigning the disclosure to model training.

[Back to Easy rooms](../README.md)
