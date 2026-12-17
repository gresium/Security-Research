# DAST

## Room objective
This completed room introduces dynamic application security testing: evaluating a running web application through requests and responses. It covers target setup, crawling/scanning, finding validation, and the limits of automated testing.

## Workflow
1. **Define target and authentication.** Confirm the lab URL, allowed paths, test accounts, and excluded functions. Add only the room host to the testing scope.
2. **Map the application.** Browse the app and build a sitemap. Authenticate where required and ensure the scanner can reach the same pages a user can.
3. **Configure a safe scan.** Use the room's DAST tool and settings. Avoid destructive checks and excessive request volume; monitor the lab for impact.
4. **Review findings.** For each alert, inspect affected endpoint, parameter, request/response, evidence, and rule rationale. A scanner finding is a hypothesis.
5. **Reproduce manually.** Use Burp Repeater or the browser to verify the behavior with one controlled request. Confirm impact and distinguish false positives.
6. **Document remediation and retest.** State the vulnerable flow, fix, and post-fix evidence. Note paths the scanner could not reach and logic flaws it cannot reliably detect.

## Limits
DAST observes runtime behavior but may miss unauthenticated routes, business-logic flaws, and code paths not exercised. Combine it with code review, dependency checks, and manual testing.

## A clean scan with limited coverage

**Practice scenario** · A dynamic report contains no findings but every protected route redirected to sign-in.

The scanner exercised the login boundary. It may never have reached the application functions behind it.

**How to verify** · Compare scanned routes with the authorised test inventory and application logs. Report authenticated coverage separately from total URLs visited.

[Back to Medium rooms](../README.md)
