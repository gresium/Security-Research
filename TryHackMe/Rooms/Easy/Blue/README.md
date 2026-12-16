# Blue

## Room overview

A beginner Windows exploitation lab focused on service enumeration and the MS17-010 (EternalBlue) weakness. Use Nmap to identify exposed services, verify the vulnerable SMB service in the lab, and use Metasploit only against the assigned target. Record the evidence that supports each decision and distinguish initial access from post-exploitation checks.

## Tools and concepts

Nmap, SMB enumeration utilities, Metasploit Framework, Windows shell

## Workflow

1. Confirm the target IP and scan TCP ports; save the output and identify SMB (typically 445).
2. Enumerate the SMB service and validate whether the exposed version/configuration matches the room's vulnerability clues.
3. Select the relevant exploit module only after confirming the target and required options; review the module's options and check command before execution.
4. Run the exploit against the room machine, verify the resulting session, then perform only the requested host-identification and flag-location tasks.
5. Document the vulnerable condition, the access gained, and practical mitigations such as patching, disabling legacy SMB, and restricting network exposure.

## Notes to capture

- Target or scenario and the scope of the exercise.
- Commands, requests, or configuration changes used, with relevant output.
- Evidence supporting each conclusion and any assumptions or limitations.
- Security impact, practical remediation, and lessons to revisit.

## Safety and scope

Perform the practical steps only against the room-provided systems and data. Treat the notes as a record of the lab workflow, not as permission to test other targets.
