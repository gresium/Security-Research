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