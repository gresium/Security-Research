# Server-side Template Injection

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

detecting and safely proving server-side template evaluation. Explores template injection caused by rendering untrusted input as a server-side template. It covers detection, impact, and why templates must separate data from executable expressions.


## Tools and how to use them

browser, Burp Repeater, lab template-rendering app.

## Room workflow

1. Identify an input reflected into a rendered page (greeting, name, or template field) and record a normal response.\n2. Submit the room's harmless arithmetic test string for the suspected template engine; check whether it is evaluated or printed literally.\n3. Use the task's engine-identification examples and compare output to determine the template syntax.\n4. Follow the room's escalation steps only against the provided app; stop once the requested proof is collected.\n5. Record input, response, engine clue, and impact.\n6. Defend by treating user input as data, using safe rendering APIs, sandboxing templates, and removing unnecessary template capabilities.

## Notes to keep

Record each task, exact command/request, result, and evidence. Use only the room's assigned environment and stop after collecting the requested proof.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Server-side%20Template%20Injection%22)
