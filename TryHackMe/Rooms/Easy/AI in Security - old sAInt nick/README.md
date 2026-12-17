# AI in Security - old sAInt nick

## Room objective
This completed seasonal room uses a fictional AI assistant to explore defensive, offensive, and software-related security tasks. It demonstrates how AI can support analysis while also producing incomplete or unsafe suggestions.

## Workflow
1. **Understand the scenario and objective.** Identify what the assistant is being asked to do and which system or data is in scope.
2. **Use AI for a bounded task.** Ask for a specific explanation, plan, or code-review observation rather than broad authority to act. Keep sensitive data out of prompts.
3. **Verify recommendations.** Check commands, security claims, and code against trusted documentation and the room evidence. Test suggestions in the lab before relying on them.
4. **Assess offensive guidance safely.** Treat exploit ideas as hypotheses. Validate only against the provided room target and stop at the requested proof.
5. **Review generated code.** Inspect dependencies, input handling, error paths, and secrets before executing or adopting it. AI-generated code may contain vulnerabilities.
6. **Record limitations.** Note hallucinations, missing context, and the evidence needed to correct the answer.

## Security takeaway
AI is an assistant, not an authority. Human review, least privilege, data minimization, and independent verification remain necessary for security decisions.

## Verify AI-assisted work
Before prompting, identify what data is safe to share and remove credentials, personal information, or proprietary material. Ask the assistant for a bounded task and context, then verify each technical claim using room evidence or trusted documentation. For code, inspect dependencies, input handling, secrets, permissions, and error paths before running it. Treat security recommendations as hypotheses. Record useful output, mistakes, and what evidence corrected them.

## Practical analysis workflow

Map the AI feature's inputs, model or retrieval components, tools, and outputs before testing. Identify where untrusted text enters, which permissions the model receives, and what sensitive data or actions are reachable. Use the room's supplied examples to test one failure mode at a time, then document the prompt, system behavior, and impact.

Assess both model behavior and the surrounding application controls. A refusal alone is not a security boundary; enforce authorization in deterministic code, scope tool permissions to the task, validate outputs before execution, and log tool calls. For every finding, state a practical mitigation and a regression test that demonstrates the blocked behavior.
