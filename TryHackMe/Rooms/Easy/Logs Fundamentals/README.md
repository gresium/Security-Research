# Logs Fundamentals

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

log formats, fields, and basic investigation. Explains why logs are essential evidence for monitoring and incident investigation. It introduces log sources and basic analysis of Windows and web-server records.


## Tools and how to use them

provided Linux/Windows/web logs, grep or supplied viewer.

## Room workflow

1. Identify the log source, format, timezone, and fields from the sample.\n2. Search the exact keyword or time range requested with the room viewer or `grep`; preserve surrounding lines for context.\n3. Extract timestamp, source/destination, user, action, and result fields relevant to the event.\n4. Sort or correlate records into a timeline, accounting for timezone differences and repeated events.\n5. Answer task questions with the specific log line(s) supporting the finding.\n6. Note gaps such as missing fields, retention, or clock drift that limit confidence.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Logs%20Fundamentals%22)
