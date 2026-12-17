# Phishing Basics

## Room objective
This completed introductory room explains phishing as a social-engineering attack delivered through email or similar channels. It develops a repeatable method for examining sender identity, message content, embedded links, and attachments without trusting the message's appearance.

## Tools
Room-provided email examples, browser, safe URL inspection, and the message-header or attachment details supplied by the exercise.

## Walkthrough
1. **Start with context.** Ask whether the recipient expected the message and whether the sender normally makes this request. Note urgency, fear, curiosity, authority, or reward as possible manipulation techniques.
2. **Validate the sender.** Compare display name, full address, domain spelling, and reply-to address. Look for lookalike domains, unrelated free-mail accounts, and mismatches between the claimed organization and actual sender.
3. **Inspect links before visiting.** Reveal the real URL without clicking, parse the hostname from the full URL, and distinguish the registered domain from misleading subdomains or path text. Consider redirects and shortened links suspicious until verified.
4. **Assess attachments and requests.** Treat unexpected documents, archives, and executable files as untrusted. Verify an unusual request through a known independent contact method; do not use contact details supplied in the suspicious email.
5. **Use headers as supporting evidence.** Read the room's authentication and routing clues. A passing sender check does not prove that a message is safe, and a failed check needs interpretation in context.
6. **Respond and preserve evidence.** Report the message using the intended channel, preserve relevant headers and URLs, and avoid replying or opening content outside the sandbox.

## Decision standard
Classify using several independent indicators. Record what is observed separately from what is inferred, and explain why the evidence supports the classification. Defenses include user reporting, mail authentication, filtering, MFA, and verified approval workflows.

## Detailed analysis notes
A useful triage order is: expected context → sender identity → request → link/attachment → headers → report. For a link, inspect the actual host from right to left: the registered domain is not necessarily the first word in a long hostname. A URL such as a trusted-brand name followed by an unrelated domain is not owned by that brand. For attachments, note extension, claimed file type, and whether the message gives a credible reason for the file; do not execute it to “see what happens.” Authentication results support sender analysis but do not establish that a message is safe, because a legitimate account can be compromised. Keep the raw message and report rationale.

## Why a signed message can mislead

**Practice scenario** · A message displays Payroll and passes DKIM for news.example.

A valid signature ties signed content to that signing domain. The display name is simply text.

**How to verify** · Compare the visible From domain with the signing domain and check alignment in trusted receiver headers. Record Reply-To separately.

[Back to Easy rooms](../README.md)
