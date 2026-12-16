# Web Application Basics

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Web Application Basics](https://tryhackme.com/room/webapplicationbasics)

## What you learn

This room covers how web applications work in a browser, URL components, HTTP requests and responses, request methods, response codes, and security-relevant headers. The practical task uses a static-site emulator to send GET, POST, and DELETE requests.

## Tools

- TryHackMe room's **View Site** HTTP request emulator
- Browser and developer tools
- HTTP request/response examples in the lesson

## Room workflow

1. In the URL task, separate the scheme, host, port, path, query string, and fragment where present.
2. In the HTTP tasks, read the request line and headers, then identify the server's status code, response headers, and body.
3. Match common methods to intent: GET retrieves, POST submits/creates, and DELETE removes, while recognizing that a server's actual behavior depends on its implementation.
4. Review the security-header examples and connect each header to the browser behavior it controls.
5. Open **View Site** for the practical task. Make a GET request to `/api/users`, then a POST request to `/api/user/2` to change Bob's country from UK to US, and a DELETE request to `/api/user/1` as directed.
6. Read the emulator response after each request and use the resulting flag only for the matching question. Reset or rerun the simulator if a previous state change affects a later request.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/webapplicationbasics)
- [MDN: HTTP messages](https://developer.mozilla.org/en-US/docs/Web/HTTP/Messages)