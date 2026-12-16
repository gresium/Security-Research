# SAST

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

source-code scanning and static finding triage. Introduces static application security testing by examining source or compiled code without running the application. It covers findings, triage, and how static analysis fits into development.


## Tools and how to use them

room source repository/editor and specified SAST tool.

## Room workflow

1. Open the provided source code or repository at the version named in the task.\n2. Run the room's static analyzer or inspect the flagged code path, keeping the scan scope limited to the supplied project.\n3. For each finding, trace source input to the sensitive sink and identify sanitization/validation or missing authorization.\n4. Review rule, file, and line context; determine whether it is exploitable or a false positive.\n5. Suggest a code-level fix and rerun the scan or inspect the changed path to verify the issue is addressed.\n6. Record tool, finding, evidence, severity, and remediation; note that static analysis does not prove runtime behavior.

## Notes to keep

Record each task, the exact command/action, result, and evidence. Keep investigations and testing within the TryHackMe environment.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22SAST%22)
