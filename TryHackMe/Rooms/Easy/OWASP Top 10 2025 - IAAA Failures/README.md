# OWASP Top 10 2025: IAAA Failures

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Can a refund be traced to one authorised employee?**

## Evidence review

1. Separate identity, authentication, authorisation and accountability. Assign the actor, proof of sign-in, permission decision and transaction history to those four columns.
2. Join the refund ID to the sign-in and approval records. A shared support name can identify a team without identifying the person who approved the amount.

## Separating identity, permission and accountability

> **Illustrative evidence** · A shared support account can approve refunds and the log records only support.

1. Find the refund event and identify what the log actually records. A shared username identifies a group account rather than a particular employee.
2. Compare the permission used with the staff member’s assigned role. Authentication and permission to approve a refund answer different questions.
3. Trace the refund transaction ID through sign-in, approval and ledger records. Record any point where individual attribution disappears.

**Interpretation** — A defensible audit trail links a named actor to the approved amount and decision. A shared account alone cannot supply that evidence.

## Assessment

> **Potential impact** · Shared identities can conceal unapproved transactions and frustrate investigations.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use individual authentication, scoped approval rights and tamper-resistant transaction records. |

## Retest

Review a permitted refund and a denial. Both must identify the actor, affected transaction, decision and time without exposing payment secrets.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room summary

This completed room covers the OWASP Top 10 2025 categories connected to Identity, Authentication, Authorisation, and Accountability: A01 Broken Access Control, A07 Authentication Failures, and A09 Logging & Alerting Failures. Its practical challenges demonstrate how failures at these layers can expose other users' data or hide malicious activity.

## Tools and setup

Start the practical VM and use the AttackBox or a VPN-connected browser. Burp Suite is useful for capturing and changing HTTP requests. Use only the accounts, records, and target provided in the room.

## Walkthrough

### 1. Model IAAA

Keep the sequence clear:

1. **Identity:** which account or service is acting?
2. **Authentication:** how is that identity proved?
3. **Authorisation:** what may it do?
4. **Accountability:** can the action be recorded and attributed?

A failure earlier in the chain can undermine later controls.

### 2. A01: Broken Access Control

Log in with the room account and inspect normal requests for user IDs, record IDs, and role-sensitive actions. Replay a request in Burp after changing only the object identifier or action. Check whether the server authorizes the current user on every request; do not rely on the interface hiding a button.

### 3. A07: Authentication Failures

Review registration, login, and session behavior in the practical. Test the room's supplied identity edge cases and observe whether the server canonicalizes usernames consistently. Compare failed and successful login responses without inferring account existence from one signal alone. Record what the session cookie does after authentication.

### 4. A09: Logging and alerting failures

Perform the permitted room actions and inspect the available records or responses for whether security-relevant events are logged and alerted on. Consider whether the event contains an actor, action, target, timestamp, and outcome. A log entry without detection or actionable context may not support timely response.

## Findings and defenses

Authorization must be enforced server-side for each object and action. Authentication should use robust credential and session controls. Logging should record meaningful events, protect log integrity, and feed alerts for high-risk activity. The room connects these controls: identify the actor, verify the identity, authorize the action, and preserve evidence of what occurred.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
