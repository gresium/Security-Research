# OWASP API Security Top 10

**Difficulty:** Medium  
**Platform:** TryHackMe  
**Official room:** [OWASP API Security Top 10](https://tryhackme.com/room/owaspapisecuritytop105w)

## Overview

Use the room to connect API assessment evidence to the OWASP API Security risks. Focus on authentication and authorization, object and property access, resource limits, sensitive business flows, and configuration. The room’s examples and version determine which risk labels are expected; check its task text before using a category name.

## Tools and setup

- Browser Developer Tools to observe API requests.
- Burp Suite Repeater or curl to replay the room’s requests.
- The room’s test accounts, roles, and API target.

## Assessment workflow

1. **Map the API:** record each route, HTTP method, content type, authentication mechanism, object identifier, and response shape encountered in the room.
2. **Establish a baseline:** capture a valid request and response under the provided identity. Keep its session token intact while changing one variable at a time.
3. **Check object-level authorization:** where the task provides multiple objects/accounts, compare access as the authorized user and test only the room’s specified alternate object. Confirm whether the server checks ownership.
4. **Check property-level authorization:** inspect whether fields can be read or changed beyond what the role should permit. Compare the submitted JSON fields and returned properties with the task’s expected permissions.
5. **Check authentication and resource controls:** examine token handling and the room’s examples of rate limits or expensive operations. Record repeat behavior and response evidence instead of treating one error code as proof.
6. **Classify and report:** map the demonstrated behavior to the exact OWASP risk name and version used by the room. Include route, role, object, request, response, impact, and a specific remediation.
7. **Mitigate:** enforce authorization for each object and property on the server, validate schemas, apply appropriate rate limits, protect sensitive business flows, and maintain an API inventory.

## Important distinction

The OWASP API Top 10 is an awareness taxonomy, not a complete penetration-testing checklist. Use the room’s evidence to explain the actual risk and its impact rather than assigning a category based on a label alone.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/owaspapisecuritytop105w)
- [OWASP API Security Top 10, 2023](https://owasp.org/API-Security/editions/2023/en/0x11-t10/)
- [OWASP API Security Developer Guide](https://devguide.owasp.org/en/07-training-education/07-api-top-ten/)
