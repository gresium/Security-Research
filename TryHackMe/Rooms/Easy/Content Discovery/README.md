# Content Discovery

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How many distinct resources does the saved report actually describe?**

## Evidence review

1. Group the existing responses by final destination, content type and stable page title. Exclude changing request identifiers when comparing templates.
2. Compare the largest group with the application’s known error page and approved route manifest. Some applications return a single front end for every route.

## When every path looks valid

> **Illustrative evidence** · A saved report lists hundreds of pages returning 200 with nearly identical lengths.

1. Group the existing report by status, response length and page title. Separate redirects before comparing returned page bodies.
2. Compare each group with the saved fallback page after excluding changing timestamps. A common template can make different paths appear identical.
3. Check the application route inventory for the remaining distinct page types. This links a response to a maintained resource.

**Interpretation** — If 100 rows all render the same fallback template, report 100 responses and one observed template. Do not infer 100 pages.

## Assessment

> **Potential impact** · A large status-only inventory can conceal real configuration differences under hundreds of duplicate entries.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Maintain a route manifest and predictable missing-resource behaviour for each application type. |

## Retest

Compare a documented route with the application’s own missing-route fixture. Verify the returned status and content match the design.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
