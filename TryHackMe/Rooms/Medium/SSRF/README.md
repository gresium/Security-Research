# SSRF

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

Server-side request forgery: a web server is tricked into making a request chosen by the user. The lab focuses on recognising URL-fetch features, testing what the server can reach, and understanding why internal resources are at risk.

## Tools

- **Browser and Burp Suite:** inspect the room application's requests and modify the URL or host parameter in scope.
- **curl:** reproduce a specific lab request when useful.
- **TryHackMe target:** only test the assigned machine and endpoints.

## Step-by-step workflow

1. Start the room target and open its web application. Browse normally first; identify any feature that fetches a URL, previews a resource, checks a webhook, or loads an image.
2. Intercept that action in Burp Proxy. Note the parameter containing the URL and the response behavior before changing anything.
3. Replay the request in Repeater. Change only the URL parameter and compare status, response length, and returned content.
4. Test the room's instructed local/internal destinations and ports. Observe whether the application blocks, redirects, or returns a response; use the exact host and path clues given in the task.
5. If filters are part of the challenge, vary URL representations only as directed by the room and record which validation is bypassed. Do not probe real internal networks.
6. Use the returned evidence to answer the task. Explain which request was made by the server and what resource it reached.
7. For defenses, recommend allowlisting expected destinations, rejecting private/link-local addresses after DNS resolution, validating redirects, and enforcing outbound network restrictions.

## Reference

[TryHackMe: SSRF](https://tryhackme.com/room/ssrf)