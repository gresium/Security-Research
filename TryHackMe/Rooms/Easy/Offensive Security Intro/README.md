# Offensive Security Intro

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Did FakeBank authorise the transfer?**

## Evidence review

1. Read the account number and balance from the simulated statement. Identify the operator separately. Account 8881 names the destination, while approval belongs to the person initiating the credit.
2. Match the receipt to the ledger by transaction ID. Compare the actor’s role at that moment with the staff-only transfer policy. A visible form alone proves nothing about the server decision.

## Who approved the transfer?

> **Illustrative evidence** · Opening balance −1,250 · deposit 2,000 · closing balance 750

1. Write the opening balance with its minus sign. Add the deposit once. This checks whether the displayed change is arithmetically consistent.
2. Compare the account on the receipt with the account on the ledger. A correct total on another account would be irrelevant.
3. Find the actor and approval decision in the audit trail. The recipient alone cannot establish who approved the money movement.

**Interpretation** — The expected balance is 750. If the page shows 2,750, check for two entries with different transaction IDs before blaming the display.

## Assessment

> **Potential impact** · An unapproved credit changes the ledger even when every calculation is correct.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Enforce the role and account relationship within the transaction. Log the acting identity and decision. |

## Retest

Compare customer, staff and anonymous fixtures. Only the approved staff case should post one credit. Verify a duplicate receipt cannot produce two entries.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Objective

Use a simulated FakeBank website to see how an ethical hacker finds an exposed page and demonstrates its impact. The target is the room's fake banking application only.

## Tools

- **TryHackMe simulated desktop and browser:** interact with FakeBank.
- **Terminal and Dirb:** enumerate web paths that are not linked from the visible site.

## Walkthrough

### 1. Think like a hacker

Read the opening scenario and identify the term for legally simulating an attack to find weaknesses: **penetration testing**.

### 2. Open FakeBank

Start the room's simulated desktop. FakeBank opens in the browser. Inspect the page and note the account number shown for the lab account: **8881**.

### 3. Find hidden pages with Dirb

Review the Dirb results from the simulated desktop. Dirb checks the site for common directory and page names. In its output, lines beginning with `+` indicate paths it found. The room already identifies `/images`; record the other discovered path, then open it in the browser.

### 4. Demonstrate the exposed admin function

Review the administrative page in the FakeBank simulation.

Use the lab account number **8881** and deposit **$2,000 or more**. Return to the account page and confirm that the balance is now positive. The green confirmation text is the room's final answer.

## Why this works

The application left a sensitive admin page reachable at a predictable, unlinked path and failed to enforce authorization on the transfer function. Finding a hidden URL is not itself a security flaw; the issue is that the page allowed an unauthorized action.

## Defensive takeaway

Do not rely on hiding URLs. Require server-side authentication and authorization for administrative actions, validate every transfer, and log sensitive operations. Restrict directory discovery findings by fixing the access control that exposes the function.

## Notes from my run

- Target: `fakebank.thm`
- Discovery tool: `dirb`
- Hidden admin path: `/bank-transfer`
- Result / flag: add the exact green confirmation text you saw in your own run.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
