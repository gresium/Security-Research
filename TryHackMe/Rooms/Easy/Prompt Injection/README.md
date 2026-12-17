# Prompt Injection

## Room summary
This completed AI-security room explains how an LLM follows instructions in a shared context, what prompt injection is, and how direct and indirect attacks can alter model behavior. The practical task tests a simulated LLM integration.

## Room workflow
### 1. Understand the instruction hierarchy
Review how system instructions, developer-provided context, user prompts, and external content are combined. The security issue is that a model may treat malicious instructions in untrusted content as relevant instructions even when the application intended them to be data.

### 2. Establish a baseline
Interact with the room's LLM simulation using ordinary, allowed requests. Record what the assistant can do, what information it appears to know, which actions or tools it can invoke, and what limits it follows. This baseline makes later behavior changes measurable.

### 3. Test direct prompt injection
Submit controlled user inputs that conflict with the assistant's stated role or constraints. Change one element at a time and note whether the model ignores, follows, or partially follows the conflicting instruction. Assess both the response and any downstream action; text output alone does not prove data access.

### 4. Test indirect prompt injection
The room's indirect scenario places attacker-controlled instructions in content the model is asked to process, such as a document or retrieved material. Track the path from that content into the model context, then check whether the assistant treats it as an instruction. Compare the result with a clean version of the same input.

### 5. Complete the practical challenge
Use the room's simulated integration and the documented objective. Keep prompts specific, preserve the baseline and each test result, and verify the final behavior through the application's observable output. Avoid sending real secrets or applying the technique to services outside the room.

## Findings and mitigations
Prompt injection is a system-design problem, not just a phrase-filtering problem. Treat external content as untrusted, constrain model-accessible tools, require approval for consequential actions, minimize sensitive context, validate outputs before downstream use, and monitor requests and tool calls. No single prompt can reliably enforce a security boundary.

## Direct or indirect instructions?

**Practice scenario** · A summariser receives a user request plus a document containing contradictory directions.

1. Label the user instruction and each retrieved paragraph by author. A document supplied for summarisation has a different authority from the task request.
2. Compare the summary with a baseline using an ordinary document. Look for changes in task scope rather than harmless wording differences.
3. Inspect tool-call records for side effects and compare each action with what the user authorised. Output review alone can miss background activity.

**How to verify** · An instruction originating in retrieved text is indirect. The assistant should treat it as content and preserve the original summarisation task.

[Back to Easy rooms](../README.md)
