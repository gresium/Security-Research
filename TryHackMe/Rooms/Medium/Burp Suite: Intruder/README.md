# Burp Suite: Intruder

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

automated parameterized web requests and response comparison. Introduces Burp Intruder for automating controlled web requests. It covers attack configuration and response analysis for authorized application testing.


## Tools and how to use them

Burp Proxy, Intruder, room web app and provided wordlist.

## Room workflow

1. Capture the room's request in Proxy history and send it to Intruder.\n2. In the Positions tab, clear automatic markers if needed and mark only the parameter the task instructs you to test.\n3. Choose the attack type based on the exercise (Sniper for one payload position, Battering ram/Pitchfork/Cluster bomb only when multiple positions are specified).\n4. Load the supplied payload list and configure only the room-required options; keep request rate controlled.\n5. Start the attack and compare status, length, response time, or grep-match columns to identify an outlier.\n6. Open the candidate response, verify it manually, and record the request/response evidence. Limit traffic to the lab.

## Notes to keep

Record the task, the exact command/request, the result, and the evidence that supports your answer. Use only the assigned room assets and scope.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Burp%20Suite%3A%20Intruder%22)
