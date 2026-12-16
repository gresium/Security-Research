# Hydra

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

controlled online login testing against the room service. Introduces Hydra as a network login testing tool in an authorized lab. It demonstrates how weak credentials can be tested and why rate limits, MFA, and strong passwords matter.


## Tools and how to use them

Hydra, supplied test target/account and room wordlist.

## Room workflow

1. Read the task for the exact protocol, target IP, port, login endpoint, field names, and allowed wordlist.\n2. Confirm the room host is reachable and identify the service before attempting authentication.\n3. Use the command pattern shown in the task, substituting only its lab values; constrain the username/password list and request rate.\n4. Observe Hydra's success output and verify the credential by logging in once to the room service.\n5. Stop after obtaining the requested proof; avoid running against real services or large unapproved lists.\n6. Record the command, scope, result, and defensive controls: MFA, throttling/lockout, strong password screening, and monitoring.

## Notes to keep

Record each task number, the command/action, and the evidence behind your answer. Use only the files, accounts, and infrastructure supplied by the room.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Hydra%22)
