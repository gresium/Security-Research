# Pickle Rick

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

web directory discovery, exposed clues, and command execution in a themed lab. A beginner web room that combines service enumeration and web exploitation in a themed lab. It practices discovering exposed content, using clues, and retrieving evidence from a target.


## Tools and how to use them

Nmap, Gobuster, browser, source view, target terminal.

## Room workflow

1. Start the target and scan its IP with the room's prescribed Nmap command; identify the web service.\n2. Open the site and inspect page source/comments for usernames or clues.\n3. Enumerate web paths with the room's wordlist and Gobuster; check `robots.txt` and validate discovered paths in the browser.\n4. Use the provided credentials/clues only in the target application or SSH service indicated by the room.\n5. Follow the challenge's intended command-execution route to locate the ingredient files and retrieve only the requested flags.\n6. Save each clue, path, and command in sequence; avoid destructive commands.

## Notes to keep

Record each task number, command/action, and supporting evidence. Use only the room's supplied targets, files, and accounts.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Pickle%20Rick%22)
