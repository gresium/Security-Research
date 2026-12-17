# Phishing - Merry Clickmas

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

## A festive delivery notice

**Practice scenario** · An email promises a seasonal gift but asks for a work login to rearrange delivery.

Read the destination hostname from the saved message. In gifts.example.org.delivery.test the controlling domain is delivery.test.

**How to verify** · Check the original order through the known staff portal. Preserve the message ID so the mail team can locate other copies.

[Back to Easy rooms](../README.md)
