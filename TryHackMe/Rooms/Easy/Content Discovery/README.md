# Content Discovery

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

finding hidden web paths and files with wordlists. Shows how to find hidden files, directories, and resources on a web server. It introduces discovery techniques and explains how exposed content can reveal application functionality.


## Tools and how to use them

Gobuster or room-prescribed tool, browser, curl.

## Room workflow

1. Start the room website and note its base URL. Browse visible links and inspect page source/robots.txt for clues.\n2. Use the task's wordlist and command against the lab host, for example `gobuster dir -u http://<TARGET> -w <WORDLIST>`.\n3. Compare status codes and response lengths; confirm likely paths in the browser or with `curl -i`.\n4. Check discovered directories for linked files and clues, staying within the target.\n5. Record the exact command, wordlist, discovered path, and evidence relevant to each question.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Content%20Discovery%22)
