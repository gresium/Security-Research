# Burp Suite: Repeater

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

manual HTTP request editing and replay. Practices capturing, editing, and resending HTTP requests with Burp Repeater. It demonstrates how controlled request changes help test application behavior.


## Tools and how to use them

Burp Proxy and Repeater, room target.

## Room workflow

1. Set the room browser proxy and visit the target. In Proxy HTTP history, select the request used by the task.\n2. Send it to Repeater, then send the unmodified request once to establish the baseline response.\n3. Change one value at a time (method, parameter, cookie, header, or body) as requested by the task.\n4. Compare status, headers, length, and body after each send; use Burp's response rendering/search to locate relevant content.\n5. If authentication matters, preserve the room session cookie and note when it expires.\n6. Record the minimal request change and response evidence that answers the task; do not test outside the lab.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Burp%20Suite%3A%20Repeater%22)
