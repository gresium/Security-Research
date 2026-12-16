# Net Sec Challenge

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

practical network service enumeration and protocol clues. Applies beginner network-security knowledge through practical challenges. It reinforces traffic analysis and the interpretation of network evidence.


## Tools and how to use them

AttackBox, Nmap, netcat/curl, supplied target.

## Room workflow

1. Start the target and copy its address. Run the room's instructed Nmap scan and record open ports.\n2. For each open service, connect with the appropriate client (browser/curl for HTTP, `nc` for a simple TCP banner, or the tool named by the task).\n3. Follow the task's clues to inspect service responses and protocol behavior; avoid guessing from port numbers alone.\n4. When a question asks for a value, find it in the actual service response and preserve the command/output.\n5. Correlate the ports and responses to identify the network-security issue the challenge demonstrates.\n6. Stop at the assigned host; do not scan unrelated addresses.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Net%20Sec%20Challenge%22)
