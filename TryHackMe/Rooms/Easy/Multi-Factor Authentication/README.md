# Multi-Factor Authentication

## Room objective
This completed room explains MFA, the factor categories, common implementations, and the importance of secure enrollment and recovery. It shows how a second factor reduces the impact of stolen passwords without making accounts invulnerable.

## Walkthrough
1. **Classify factors.** Knowledge (password/PIN), possession (security key/device), and inherence (biometric) are different factor types. Two passwords are not two factors.
2. **Compare methods.** Review authenticator codes, push approval, hardware security keys, SMS, and biometrics. Consider phishing resistance, device compromise, recovery, and usability.
3. **Follow enrollment.** Verify the account owner before registering a factor, bind it securely, and provide recovery codes through a protected channel.
4. **Test authentication and recovery.** Complete the room's login flow and observe how lost devices are handled. Recovery must not be weaker than normal authentication.
5. **Assess fatigue and interception.** Push approval can be abused through repeated prompts; SMS can be vulnerable to SIM swapping; codes can be phished. Use number matching or phishing-resistant keys where possible.
6. **Apply policy.** Require stronger MFA for privileged, remote, and sensitive actions, and monitor factor changes.

## Takeaway
MFA improves account security when enrollment, authentication, and recovery are all protected. It complements strong unique passwords and conditional access controls.

## Enrollment and recovery checks
Test enrollment, login, factor change, lost-device recovery, and account reset as separate flows. Confirm a second factor is independent of the password and that recovery does not bypass MFA with weaker verification. Compare TOTP, push, SMS, and hardware-key phishing resistance. Use number matching or FIDO-style keys for privileged access where available. Record factor changes and alert on unexpected enrollment; MFA only helps if recovery and session controls are also secure.

## Practical analysis workflow

Run the room's enumeration steps first and record the exposed services and versions. For each candidate weakness, connect the observed service to the room's stated vulnerability, verify prerequisites, and keep the exploit directed at the assigned machine. Capture the proof of initial access separately from proof of elevated access; they answer different questions.

Use the minimum commands needed to establish impact. Record the account context, relevant process or file evidence, and the cleanup or reset state. In a defensive summary, include the root cause, the vulnerable configuration, patch or mitigation, and a way to validate the fix without repeating the exploit.
