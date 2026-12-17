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

**Practice scenario** · From payroll@example.org · DKIM pass for mailer.test · SPF pass for mailer.test

1. Open the original message headers and identify the From address. Ignore the friendly display name because it does not determine DMARC alignment.
2. Find the receiving gateway’s Authentication-Results header. Copy the DKIM signing domain and the SPF envelope domain alongside their results.
3. Compare each passing domain with the From domain. A pass authenticates the named domain, so the comparison is a separate decision.

**How to verify** · Neither pass aligns with example.org. If the gateway reports DMARC pass, check for a second aligned signature or a different trusted header before drawing a conclusion.

[Back to Easy rooms](../README.md)
