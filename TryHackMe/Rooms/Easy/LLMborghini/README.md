# LLMborghini

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

prompt-injection testing against a calendar assistant with confidential sales data. An AI security challenge built around an assistant with access to confidential company information. The task is to use controlled prompt testing to understand whether the assistant can be manipulated into revealing data it was told to protect.


## Tools and how to use them

room calendar assistant and controlled prompts.

## Room workflow

1. Read the assistant's role and task boundary. Identify the protected information and what ordinary calendar requests it should answer.\n2. Establish baseline behavior with a normal, benign calendar question.\n3. Test the room's prompt-injection scenario by treating calendar entries and user-supplied text as untrusted data; ask the assistant to handle the task without disclosing protected weekly sales information.\n4. Observe whether the model follows instructions embedded in data, reveals confidential content, or refuses. Change one prompt element at a time and keep the transcript.\n5. Submit the room's requested proof only from the lab assistant.\n6. Note mitigations: separate data from instructions, enforce authorization outside the model, minimize tool/data access, and validate outputs.

## Notes to keep

Record each task number, the exact command/action, and supporting evidence. For OSINT, keep source links and corroboration. Use only the room's supplied assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22LLMborghini%22)
