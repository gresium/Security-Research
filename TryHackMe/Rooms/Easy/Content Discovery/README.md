# Content Discovery

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Content Discovery](https://tryhackme.com/room/contentdiscoveryx)

## What you learn

This room covers three ways to find web content that is not linked from a site's main pages: manual discovery, automated wordlist-based discovery, and OSINT. The target is the room's web server; the goal is to identify useful paths and subdomains while keeping requests in scope.

## Tools

- Browser and page source / developer tools
- `curl`
- Gobuster (or the tool named in the task)
- The room's supplied wordlists
- Search engine query syntax for the OSINT task

## Room workflow

1. Start the lab and note its `MACHINE_IP` and any hostname specified by the room.
2. For manual discovery, inspect the website, page source, `robots.txt`, and common files such as `sitemap.xml`. Use `curl -i http://MACHINE_IP/robots.txt` if the task asks you to request it directly.
3. For automated discovery, use the provided wordlist against the lab host, e.g. `gobuster dir -u http://MACHINE_IP -w <WORDLIST>`. Review status codes and response sizes, then open interesting paths to confirm them.
4. Where the task covers subdomains or virtual hosts, use the specified domain and wordlist with the relevant Gobuster mode. Preserve the required Host header/domain and exclude wildcard responses as instructed.
5. For OSINT discovery, use the lesson's search operators (such as `site:` and `filetype:`) and record the query/result that reveals the requested resource.
6. Keep the discovered path or hostname and the method that found it together; do not brute-force domains outside the lab scope.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/contentdiscoveryx)
- [Gobuster documentation](https://github.com/OJ/gobuster)