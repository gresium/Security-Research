# File Inclusion

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

local/remote file inclusion and path traversal in a web app. Introduces local and remote file-inclusion vulnerabilities and directory traversal. It practices identifying unsafe path handling and understanding how it can expose or execute files.


## Tools and how to use them

browser, Burp Repeater, room target and supplied file paths.

## Room workflow

1. Start the target and map pages/parameters that select a file, language, or template. Capture a normal request in Burp.\n2. Replay it unchanged, then alter only the file-selection parameter with the path fragments specified in the task.\n3. Compare response content and errors; confirm the server is including or reading a file rather than merely reflecting input.\n4. Follow the room's LFI/RFI tasks in order; use only the named harmless file or lab proof.\n5. If a task introduces wrappers or log/session artifacts, use the exact provided target paths and document the mechanism.\n6. Explain the fix: fixed server-side mappings, canonical path checks, allowlists, and least privilege.

## Notes to keep

Record the task, the exact command/request, the result, and the evidence that supports your answer. Use only the assigned room assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22File%20Inclusion%22)
