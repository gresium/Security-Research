# John the Ripper - The Basics

## Room overview

A hands-on introduction to John the Ripper for identifying password hashes, selecting compatible formats, and testing candidate passwords with wordlists and rules. The exercises emphasize matching the hash type to the right cracking mode and interpreting recovered results.

## Tools and concepts

John the Ripper, unshadow, common wordlists, Linux terminal

## Workflow

1. Inspect the supplied files and determine whether they contain password hashes, shadow entries, or encrypted archives.
2. For Unix password files, combine passwd and shadow data with unshadow when the task requires it; keep original evidence unchanged.
3. Identify likely hash formats from the supplied context and test a narrowly scoped John format rather than relying on guesswork.
4. Run dictionary or rule-based checks using the provided wordlist, then inspect John’s pot file and show output for recovered credentials.
5. Explain the difference between a hash and encryption, and recommend unique passwords, strong adaptive hashing, and MFA.

## Notes to capture

- Target or scenario and the scope of the exercise.
- Commands, requests, or configuration changes used, with relevant output.
- Evidence supporting each conclusion and any assumptions or limitations.
- Security impact, practical remediation, and lessons to revisit.

## Safety and scope

Perform the practical steps only against the room-provided systems and data. Treat the notes as a record of the lab workflow, not as permission to test other targets.
