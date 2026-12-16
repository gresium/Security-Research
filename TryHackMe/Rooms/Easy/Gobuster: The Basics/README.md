# Gobuster: The Basics

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

Using Gobuster to discover web paths, subdomains, and virtual hosts in an authorized lab. The room explains how wordlists and response codes help distinguish useful findings from noise.

## Tools

- **Gobuster** on the AttackBox.
- **Room target URL/domain** and any wordlist provided by TryHackMe.
- **curl/browser:** validate a discovered path or host.

## Step-by-step workflow

1. Start the target and confirm the supplied URL is reachable. Record the exact host and protocol.
2. Find the room wordlist path with `ls /usr/share/wordlists` or use the file specified by the task.
3. Enumerate directories/files: `gobuster dir -u http://<TARGET> -w <WORDLIST>`. Add `-x <EXTENSIONS>` only when the task requests extensions.
4. Review status codes and response sizes. Open likely hits in the browser or check with `curl -i http://<TARGET>/<PATH>`; filter common false positives only after confirming the server's baseline response.
5. For DNS enumeration, use the task's domain and mode: `gobuster dns -d <DOMAIN> -w <WORDLIST>`. For virtual hosts, use `gobuster vhost -u http://<DOMAIN> -w <WORDLIST>`.
6. Validate each result manually, record the exact command and useful path/host, and answer the room tasks from the returned evidence.
7. Keep scans within the TryHackMe target. Excessively large wordlists slow the lab and create unnecessary traffic.

## Reference

[TryHackMe: Gobuster - The Basics](https://tryhackme.com/room/gobusterbasics)