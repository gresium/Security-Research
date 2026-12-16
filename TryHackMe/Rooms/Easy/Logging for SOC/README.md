# Logging for SOC

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

log source selection, event interpretation, and SOC investigation. Explains how security teams use logs to detect and investigate suspicious activity. It introduces relevant log sources and the process of correlating events.


## Tools and how to use them

room log viewer/SIEM and Windows/Linux/web log samples.

## Room workflow

1. Identify the host/application and log type for each sample; check the timestamp format and timezone.\n2. Search for the event fields requested by the task (user, IP, process, URL, status, or event ID).\n3. Filter to the relevant time window, then correlate records across sources to confirm the sequence.\n4. Inspect raw entries for context and note missing coverage or unusual gaps.\n5. Answer using exact log evidence and explain what the event proves versus what it cannot show.\n6. Record a useful detection query or alert condition from the demonstrated pattern.

## Notes to keep

Record each task number, the command/action, and the evidence behind your answer. Use only the files, accounts, and infrastructure supplied by the room.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Logging%20for%20SOC%22)
