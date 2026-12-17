# Offensive Security Intro

**Difficulty:** Easy
**TryHackMe room:** Offensive Security Intro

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

## Who approved the transfer?

**Practice scenario** · A customer sees a positive balance after a deposit. The balance alone says nothing about who authorised it.

Match the ledger entry to the authenticated actor, target account and operation. Account 8881 identifies the destination.

**How to verify** · In a corrected design a customer request leaves the ledger unchanged. An approved staff transaction creates exactly one entry.

[Back to Easy rooms](../README.md)
