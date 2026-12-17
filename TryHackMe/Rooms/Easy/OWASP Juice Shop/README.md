# OWASP Juice Shop

## Room objective
This completed application-security room uses the intentionally vulnerable Juice Shop to practice discovering and validating common web flaws through its challenge interface. The exercises reinforce reconnaissance, input testing, authentication, and evidence-based reporting.

## Tools
Browser, browser developer tools, Burp Suite Proxy/Repeater, and the Juice Shop score board/challenge descriptions.

## Walkthrough
1. **Map the application.** Browse major features, inspect requests and client-side assets, and note routes, forms, APIs, and user roles.
2. **Read the challenge objective.** Treat each challenge as a bounded test case. Identify the likely feature and data flow before sending payloads.
3. **Capture a baseline request.** Use Proxy and Repeater to replay the relevant request, changing one parameter at a time.
4. **Test the vulnerability class.** Apply the room's lesson for authentication, access control, injection, XSS, file handling, or other category. Confirm the effect in the application and challenge board.
5. **Record evidence.** Note request, response, affected object, account context, and the scoreboard confirmation. A challenge completion does not replace a clear explanation of root cause.
6. **Map defense to flaw.** Recommend server-side authorization, parameterized queries, output encoding, secure session management, or safe upload validation as appropriate.

## Safe practice
Juice Shop is deliberately vulnerable. Keep experiments inside the provided instance and avoid applying challenge payloads to real services.

## Challenge verification
For each challenge, read the objective and map it to a feature and vulnerability class. Capture the relevant request in Burp, establish normal behavior, then modify a single parameter or state. Confirm completion using the room scoreboard and preserve the request/response that proves the flaw. Explain the root cause, not just the challenge name. Match mitigations to the issue: authorization checks for access control, parameterization for injection, output encoding for XSS, and secure session handling for authentication flaws.

## Practical analysis workflow

Run the room's enumeration steps first and record the exposed services and versions. For each candidate weakness, connect the observed service to the room's stated vulnerability, verify prerequisites, and keep the exploit directed at the assigned machine. Capture the proof of initial access separately from proof of elevated access; they answer different questions.

Use the minimum commands needed to establish impact. Record the account context, relevant process or file evidence, and the cleanup or reset state. In a defensive summary, include the root cause, the vulnerable configuration, patch or mitigation, and a way to validate the fix without repeating the exploit.
