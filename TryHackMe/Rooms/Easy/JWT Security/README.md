# JWT Security

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why would a validly signed token still be unacceptable?**

## Evidence review

1. Read the receiving service’s configured issuer and accepted audiences. Treat those as authoritative requirements independent of any incoming claims.
2. Compare the redacted verification results for signature, issuer, audience, expiry and permitted algorithm. An identity token and API access token can refer to the same user while serving different purposes.

## A readable token with an invalid audience

> **Illustrative evidence** · A decoded JWT shows a valid-looking subject and an audience of billing. The receiving API handles inventory.

1. Read the inventory service’s expected audience from its configuration. Determine whether it accepts a single identifier or an approved list.
2. Compare the redacted aud claim with that configuration. A valid issuer can issue credentials for several services.
3. Check the verifier’s decision for signature, issuer, audience and expiry independently. Decoding the payload does not perform those checks.

**Interpretation** — A billing-only audience should be rejected by inventory. Record the mismatch category without copying a live token.

## Assessment

> **Potential impact** · Accepting credentials meant for another service can cross an application trust boundary.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use a maintained verifier with explicit issuer, audience, algorithm and lifetime requirements. |

## Retest

Run the verifier’s signed test fixtures for correct audience, different audience and expiry. Only the appropriate current fixture should pass.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
