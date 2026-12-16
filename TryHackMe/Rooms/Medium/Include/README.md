# Include

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

A hands-on web challenge around unsafe server-side file inclusion. The important workflow is to trace how a user-controlled value becomes a file path, confirm the behavior with harmless files, then assess impact within the room.

## Tools

- **Browser and Burp Suite Repeater:** capture and edit the inclusion request.
- **Target web application:** the room's deliberately vulnerable service.
- **Linux utilities:** inspect or decode text only when the task provides it.

## Step-by-step workflow

1. Start the room machine, open its web page, and click through the available pages. Record the URL and parameters that change when page content changes.
2. Intercept the page request in Burp. Identify the parameter that appears to select a page, template, or file.
3. Replay the request in Repeater with the original value first. Then test a benign alternate value to establish whether the parameter controls server-side file selection.
4. Follow the task's traversal/inclusion exercise using the exact paths and encoding rules it teaches. Change one part at a time and compare the response; do not guess a path outside the lab.
5. When the task introduces PHP wrappers or log/session-file techniques, use only the provided target and the exact task evidence. Note the wrapper/path, response, and resulting impact.
6. Retrieve the requested room evidence and document the vulnerable parameter and why input validation alone is insufficient.
7. Defenses: avoid building paths from user input, map opaque IDs to fixed server-side files, canonicalize paths, and restrict the application to an allowed directory.

## Reference

[TryHackMe: Include](https://tryhackme.com/room/include)