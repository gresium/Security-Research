# DAST

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How much of the application did the dynamic report cover?**

## Evidence review

1. Start with the approved function inventory. Read each saved report entry through its final redirect. Record the final page title and server-side principal rather than counting distinct URLs.
2. Separate login pages, permission refusals and actual application responses. Compare them with server logs and calculate coverage per role. Ten routes resolving to one login page represent one reachable view.

## A clean scan with limited coverage

> **Illustrative evidence** · A dynamic report contains no findings but every protected route redirected to sign-in.

1. List required application functions from the approved coverage plan. Map each saved response to a function and note the final destination after redirects.
2. Separate sign-in pages from application responses using the page title and authenticated application events. A final 200 can describe the sign-in page.
3. Calculate the proportion of required functions actually reached. Keep the raw URL count separate because many URLs can converge on one page.

**Interpretation** — If all protected routes returned to sign-in, authenticated coverage is zero. The clean report supports no conclusion about those protected functions.

## Assessment

> **Potential impact** · A clean report can hide complete absence of authenticated coverage.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Make the coverage report a release requirement and mark unassessed functions explicitly. |

## Retest

Review a fixture where the login state expires midway. The report should show reduced coverage and stop presenting unreviewed functions as clean.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
