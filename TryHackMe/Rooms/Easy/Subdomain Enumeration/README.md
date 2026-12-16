# Subdomain Enumeration

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Subdomain Enumeration](https://tryhackme.com/room/subdomainenumeration)

## What you learn

This room explains how discovering valid subdomains expands an organization's attack surface. It introduces subdomain discovery methods and how to verify candidates while staying within a defined scope.

## Tools

- TryHackMe AttackBox and room target/domain
- DNS query tools such as `dig` or `nslookup`
- The room's named enumeration utility and wordlist
- Browser only for explicitly authorized validation

## Room workflow

1. Read the brief and copy the exact domain and scope into your notes. Start the attached VM if the task provides one.
2. Use the passive discovery methods in the room to collect candidate names; record the source for each candidate.
3. For the wordlist task, use the provided wordlist and the command/mode specified by the room (DNS brute force or virtual-host discovery, depending on the task).
4. Resolve candidates with the room's DNS instructions and compare them with the baseline domain response. A wildcard record can make nonexistent names appear valid.
5. Visit only hosts explicitly included in the room scope. Confirm a candidate by checking the returned content or the task's expected response.
6. Report the subdomain and the evidence/method that found it. Do not enumerate unrelated external domains.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/subdomainenumeration)
- [TryHackMe: Content Discovery](https://tryhackme.com/room/contentdiscoveryx)