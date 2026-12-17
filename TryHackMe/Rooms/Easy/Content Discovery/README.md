# Content Discovery

## Room objective
This completed web-recon room searches for files, directories, and application resources that are not linked from the visible page. It shows how exposed backups, admin paths, and forgotten content reveal functionality or sensitive information.

## Tools
Browser, page source and developer tools, `gobuster` or `ffuf` when the lab provides them, and a focused wordlist.

## Walkthrough
1. **Inspect the visible application.** Review links, forms, page source, robots.txt, sitemap files, and response headers. Record known paths before brute forcing.
2. **Choose a wordlist and scope.** Use the room's target host and a relevant list. Start with a modest thread count to avoid unnecessary load; filter common noise such as 404 responses and wildcard pages.
3. **Enumerate directories/files.** A typical authorized command is `gobuster dir -u  -w /path/to/wordlist -x php,txt,html`. Adapt extensions and status filters to the task.
4. **Validate findings.** Visit discovered paths manually and compare status, content length, redirects, and page behavior. A 200 response may be a soft 404; a 403 still confirms a path exists.
5. **Follow clues.** Use disclosed filenames or application routes to refine later discovery. Keep each enumeration run focused and avoid treating wordlist hits as vulnerabilities automatically.
6. **Document impact.** Explain what the exposed resource reveals and whether authentication or authorization is missing.

## Defensive lessons
Remove unused files, block directory listing, protect administrative routes, and ensure backups/configuration artifacts cannot be downloaded. Monitor enumeration patterns and apply rate controls without relying on them as the sole defense.

## Tuning enumeration
Record the baseline response for a random nonexistent path first. If it returns the same status/body as a real page, account for a soft 404 using response length or content filters. Use a focused wordlist and a small number of threads; add extensions only when supported by the server/application. Validate each candidate manually, follow redirects, and inspect the page or file content. A 403 can reveal an existing path but does not prove a bypass. Stop after the room's intended discovery.

## Practical analysis workflow

Start by identifying the lab interface, target address, and whether the task uses live traffic or a supplied capture. Establish a normal baseline first. Then vary one factor at a time—destination, protocol, port, flag, or filter—and compare the resulting packets or command output. Preserve the exact command and relevant output so the finding can be repeated.

When a result is unexpected, check name resolution, routing, interface selection, local firewall behavior, and whether the target is reachable before changing scan options. Explain what the evidence proves and what it does not prove: a filtered port does not establish that a service is absent, and a single response is not a complete inventory.
