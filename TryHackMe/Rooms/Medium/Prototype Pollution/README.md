# Prototype Pollution

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

unsafe JavaScript object property merging and prototype inheritance. Explains how attacker-controlled properties can alter JavaScript object prototypes. It explores exploitation paths such as property injection, XSS, or denial of service, alongside mitigations.


## Tools and how to use them

browser/devtools, Burp Repeater, room's Node.js/web target.

## Room workflow

1. Inspect the room's JavaScript/request handling and locate the object that merges user-controlled JSON or query parameters.\n2. Establish baseline behavior with an ordinary property and record the response.\n3. Follow the task to test a prototype-related property in the lab input; observe whether inherited values affect an object or application behavior.\n4. Trace impact to the room's demonstrated sink (such as authorization logic, XSS, or denial of service) before claiming exploitability.\n5. Use only the provided target and task payloads; record exact input and output.\n6. Mitigate with safe merge logic, schema validation, null-prototype objects, and blocking dangerous keys such as `__proto__` where appropriate.

## Notes to keep

Record each task, exact command/request, result, and evidence. Use only the room's assigned environment and stop after collecting the requested proof.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Prototype%20Pollution%22)
