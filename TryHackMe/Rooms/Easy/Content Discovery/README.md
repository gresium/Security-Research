# Content Discovery

## Room objective
This completed web-recon room searches for files, directories, and application resources that are not linked from the visible page. It shows how exposed backups, admin paths, and forgotten content reveal functionality or sensitive information.

## Tools
Browser, page source and developer tools, `gobuster` or `ffuf` when the lab provides them, and a focused wordlist.

## Walkthrough
1. **Inspect the visible application.** Review links, forms, page source, robots.txt, sitemap files, and response headers. Record known paths before brute forcing.
2. **Choose a wordlist and scope.** Use the room's target host and a relevant list. Start with a modest thread count to avoid unnecessary load; filter common noise such as 404 responses and wildcard pages.
3. **Enumerate directories/files.** A typical authorized command is `gobuster dir -u http://MACHINE_IP -w /path/to/wordlist -x php,txt,html`. Adapt extensions and status filters to the task.
4. **Validate findings.** Visit discovered paths manually and compare status, content length, redirects, and page behavior. A 200 response may be a soft 404; a 403 still confirms a path exists.
5. **Follow clues.** Use disclosed filenames or application routes to refine later discovery. Keep each enumeration run focused and avoid treating wordlist hits as vulnerabilities automatically.
6. **Document impact.** Explain what the exposed resource reveals and whether authentication or authorization is missing.

## Defensive lessons
Remove unused files, block directory listing, protect administrative routes, and ensure backups/configuration artifacts cannot be downloaded. Monitor enumeration patterns and apply rate controls without relying on them as the sole defense.