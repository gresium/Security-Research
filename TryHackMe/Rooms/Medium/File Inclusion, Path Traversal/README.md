# File Inclusion, Path Traversal

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

directory traversal, PHP wrappers, and LFI impact. Explores file inclusion and path-traversal weaknesses in web applications. It covers traversal, PHP wrappers, and ways vulnerable file access can lead to sensitive-data exposure or code execution.


## Tools and how to use them

browser, Burp Repeater, lab PHP app.

## Room workflow

1. Start the room app and identify the parameter selecting a page/file. Capture a baseline request in Burp.\n2. Test the path handling with the traversal sequences given by the task; vary depth/encoding one change at a time and compare responses.\n3. Use the task's specified file path to confirm local file inclusion; note application errors and returned content.\n4. For PHP wrapper tasks, apply the exact wrapper syntax taught in the room to the lab parameter and inspect the encoded response as directed.\n5. Follow the room's LFI-to-RCE/log/session tasks only on its target and use the supplied paths.\n6. Document root cause and fix: avoid user-controlled paths, constrain canonical paths, disable unnecessary wrappers, and isolate permissions.

## Notes to keep

Record each task, exact command/request, result, and evidence. Use only the room's assigned environment and stop after collecting the requested proof.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22File%20Inclusion%2C%20Path%20Traversal%22)
