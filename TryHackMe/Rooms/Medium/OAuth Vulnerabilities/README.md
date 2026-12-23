# OAuth Vulnerabilities

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which OAuth transaction does the callback belong to?**

## Evidence review

1. Open the redacted login timeline. Pair the initial client request with the callback using its transaction reference, expected issuer and browser-session binding. Keep codes and tokens out of evidence.
2. Review state validation, redirect matching and PKCE verification as separate controls. State links browser activity, while PKCE binds code redemption to the initiating client’s proof. A successful result at one step cannot stand in for the others.

## Which OAuth check failed?

> **Illustrative evidence** · A callback arrives with a valid-looking authorisation code but a state value from a different browser session.

1. Find the transaction record created when sign-in began. Note its anonymised browser-session reference and initiation time without copying authorisation codes.
2. Compare the callback’s state-validation event with that transaction. A valid-looking code does not establish that the same browser initiated the request.
3. Follow the decision into the client’s session audit. A state mismatch should end the transaction before any authenticated application session is created.

**Interpretation** — A recorded mismatch followed by rejection is expected. If another sign-in later succeeds, compare transaction IDs before treating it as part of the same flow.

## Assessment

> **Potential impact** · Accepting a callback under the wrong browser transaction can associate a user with an unintended identity.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use a maintained OAuth client with exact registered redirects, transaction binding and enforced PKCE where applicable. |

## Retest

Review valid, mismatched, expired and already consumed transaction fixtures. Only the correct current transaction should establish one local session.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective

Understand OAuth 2.0 roles, grant types, and authorization flows, then inspect practical weaknesses involving token theft, OAuth CSRF, and the implicit grant. The final section relates these issues to OAuth 2.1 evolution.

## Tools

- **Browser and browser developer tools:** follow redirects and inspect URL fragments, cookies, and storage.
- **Burp Suite Proxy/Repeater:** capture and compare authorization and callback requests in the room.
- **Room-provided accounts/application:** use only these test identities and endpoints.

## Task-by-task workflow

1. **Introduction:** identify OAuth as an authorization framework and review the recommended background rooms (Protocols & Servers and How Websites Work).
2. **Key Concepts:** map the resource owner, client, authorization server, and resource server. Distinguish an access token from a user's password and from an identity assertion.
3. **OAuth Grant Types:** compare the grants covered in the room and identify the client type and trust assumptions for each.
4. **How OAuth Flow Works:** capture a normal authorization redirect. Track `client_id`, `redirect_uri`, `response_type`, `scope`, `state`, and the callback response as applicable.
5. **Identifying OAuth Services:** inspect the room site's login flow and identify the authorization endpoints and roles from the requests.
6. **Exploiting OAuth — Stealing OAuth Token:** follow the room's token-handling exercise. Identify where the token is exposed and verify which response/location/storage contains it.
7. **Exploiting OAuth — CSRF in OAuth:** compare the legitimate and modified authorization requests and check how the flow binds a request to the initiating session (for example, through `state`).
8. **Exploiting OAuth — Implicit Grant Flow:** inspect how the token is returned and where the browser can expose it. Use only the task's lab account and application.
9. **Other Vulnerabilities and OAuth 2.1:** connect the observed issues to modern flow recommendations and secure redirect/token handling.
10. **Conclusion:** submit the completion task and record the vulnerable request, observed impact, and corresponding fix.

## Defensive checks

Use exact redirect URI matching, validate `state`, prefer modern authorization-code flows with PKCE, keep tokens out of unsafe browser storage, validate token audience/scope, and avoid exposing secrets in URLs.

## Research boundary

TryHackMe publishes the task titles and learning objectives publicly, while the detailed exercise text is Premium-gated. The steps above follow those task titles and the normal OAuth evidence flow; use the room's current instructions for exact parameters and payloads.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
