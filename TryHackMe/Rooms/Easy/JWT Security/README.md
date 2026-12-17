# JWT Security

## Room objective
This completed room examines JSON Web Tokens, their structure, signing, validation, and common implementation errors. It shows how token claims affect application identity and why a token must be verified rather than merely decoded.

## Tools
Browser, Burp Suite, a JWT decoder/viewer for inspection, and the room's target application. Never paste a real production token into a public website.

## Walkthrough
1. **Capture the token.** Find it in the room's cookie, authorization header, or response. Preserve it locally and identify the three Base64URL sections: header, payload, and signature.
2. **Decode without trusting.** Read algorithm and claims such as subject, issuer, audience, and expiry. The first two sections are encoded, not encrypted; anyone holding the token can read them.
3. **Check validation behavior.** Determine whether the server verifies signature, allowed algorithm, issuer/audience, expiry, and key use. Altering a claim in the client should fail if validation is correct.
4. **Test the room's vulnerable case.** Follow the specific weakness shown in the task, changing only the token element under test. Observe whether the server accepts the modified token and verify the resulting authorization state.
5. **Review key handling.** Consider secret strength, key rotation, and whether public-key verification is implemented consistently.
6. **Recommend fixes.** Use a vetted JWT library, pin accepted algorithms, validate all relevant claims, use short lifetimes, and revoke/rotate credentials when compromised.

## Key warning
A decoded token is not proof of a valid identity. The signature and claims must be validated server-side on every protected request.

## Token test checklist
Decode header and payload locally; record algorithm, issuer, audience, subject, expiry, and any role claim. Do not share live tokens. Modify a claim only in the room token and test whether signature verification blocks the change. Check for algorithm confusion or weak key handling only as taught in the task. Confirm the server's accepted role via a protected endpoint, not by reading the token's payload. Recommend a trusted library, fixed algorithm allowlist, strict claim validation, short lifetime, and secure key rotation.

## Practical analysis workflow

Run the room's enumeration steps first and record the exposed services and versions. For each candidate weakness, connect the observed service to the room's stated vulnerability, verify prerequisites, and keep the exploit directed at the assigned machine. Capture the proof of initial access separately from proof of elevated access; they answer different questions.

Use the minimum commands needed to establish impact. Record the account context, relevant process or file evidence, and the cleanup or reset state. In a defensive summary, include the root cause, the vulnerable configuration, patch or mitigation, and a way to validate the fix without repeating the exploit.
