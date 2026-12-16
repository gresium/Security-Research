# Mother's Secret

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

source-code review and web-app exploitation in the Nostromo scenario. A code-analysis and web-application security challenge set on the Nostromo. You investigate a compromised system and analyze the application before testing its vulnerabilities in the provided lab.


## Tools and how to use them

TryHackMe lab web app/source files; browser, Burp Suite, code editor.

## Room workflow

1. Start the Nostromo lab and read the scenario/task clues. Identify the app URL and any source code or artifacts supplied.\n2. Browse the application normally; map endpoints, parameters, login behavior, and visible functionality.\n3. Review the provided code to trace input from source to sensitive operation. Search for the vulnerable function/route and determine the exact input validation or authorization flaw.\n4. Reproduce the behavior with a baseline request, then change only the relevant parameter in Burp Repeater.\n5. Verify impact using the room's intended proof and collect the requested evidence/flags.\n6. Document the code-level root cause and a specific fix; keep tests restricted to the Nostromo target.

## Notes to keep

Record each task number, the exact command/action, and supporting evidence. For OSINT, keep source links and corroboration. Use only the room's supplied assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Mother's%20Secret%22)
