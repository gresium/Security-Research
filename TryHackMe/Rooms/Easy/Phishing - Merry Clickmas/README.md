# Phishing - Merry Clickmas

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which part of a holiday notification deserves investigation?**

## Evidence review

1. Reduce the message to its requested action. Accepting an invitation and entering work credentials are different decisions. Note any deadline designed to shorten that decision.
2. Compare the saved message’s display name, actual address and reply target. If the email gateway rewrote the link, consult its recorded original destination before attributing the domain.

## A festive delivery notice

> **Illustrative evidence** · Visible link gifts.example.org · actual destination https://gifts.example.org.delivery.test/claim

1. Open the saved message source and locate the anchor text. Find its matching href because the visible caption can be chosen independently.
2. Isolate the hostname between the scheme and the first slash. Read the labels from the right so familiar words on the left do not dominate the decision.
3. Compare the destination with the approved delivery provider and check the order reference through an existing company portal. Keep the message ID for reporting.

**Interpretation** — The example points under delivery.test. If a mail gateway rewrote the link, use its recorded original destination before deciding who controlled it.

## Assessment

> **Potential impact** · An employee could send information outside the organisation while believing they are replying to HR.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Publish employee benefits through the known staff portal and preserve original headers in reported mail. |

## Retest

Compare an approved campaign with a simulated lookalike. Check that legitimate suppliers are documented and that reports preserve the message ID.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed seasonal phishing exercise uses a staged inbox and festive lures to show how attackers disguise requests as routine messages. The task is to inspect message content, identify suspicious links or requests, and make a reasoned decision before interacting.

## Tools
Room email interface, browser link preview or address bar, and (where provided) the message-header view. No attachment should be opened outside the lab.

## Walkthrough
1. **Triage the inbox.** Read the sender display name and actual address, subject, greeting, urgency, and requested action. Note mismatches such as a trusted-looking display name paired with an unrelated domain.
2. **Inspect the message body.** Look for pressure, unusual payment or credential requests, unexpected attachments, spelling/style changes, and claims that bypass normal approval processes. A holiday theme is context, not proof either way.
3. **Check links safely.** Hover or copy the destination without opening it. Compare the displayed text with the destination hostname, inspect lookalike characters and subdomains, and consider whether the destination is expected for the sender.
4. **Review headers when available.** Identify sender-related fields and authentication results supplied by the lab. Treat SPF/DKIM/DMARC as evidence about message authorization, not a guarantee that the content is harmless.
5. **Classify and report.** Select the room's requested phishing or legitimate classification and record the specific indicators supporting it. If the message is suspicious, report it through the simulated process rather than replying or forwarding it casually.

## Analyst notes
Keep the message identifier, sender, destination domain, indicators, classification, and evidence. Avoid relying on a single spelling mistake or a single authentication result; combine context, sender identity, link destination, and the requested action.

## Detailed analysis notes
For every suspicious message in the room, preserve the message before classifying it. Compare the sender's display name with the actual mailbox and reply-to value; then compare the real URL hostname with the text shown in the email. Record which clue is direct evidence and which is an inference. When the room presents a legitimate message, note what normal business context supports it so the analysis does not become “everything unusual is phishing.” Treat urgency, unexpected requests, and holiday-themed personalization as signals to investigate, not as proof by themselves. The correct analyst action is to report through the simulated channel and verify unusual requests out of band.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
