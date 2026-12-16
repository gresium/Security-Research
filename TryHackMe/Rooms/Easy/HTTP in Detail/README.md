# HTTP in Detail

**Difficulty:** Easy  
**Platform:** TryHackMe

## Room overview

Explores HTTP requests and responses, methods, status codes, headers, and cookies. The room shows how web traffic can be inspected and how these details matter during web security testing.

## What the room teaches

Explores HTTP requests and responses, methods, status codes, headers, and cookies. The room shows how web traffic can be inspected and how these details matter during web security testing.


## Tools and how to use them

browser developer tools or Burp Suite, curl.

## Room workflow

1. Inspect a normal browser request and identify request line, headers, body, and response status.\n2. Compare GET and POST examples; note where parameters appear and how content type describes a request body.\n3. Read the response status and headers, including `Set-Cookie`, `Location`, and content type when present.\n4. Use `curl -i <URL>` for a room-provided URL to display headers; use `curl -X <METHOD>` only as the task directs.\n5. In Burp or developer tools, compare the browser request with the server response and identify cookies/session state.\n6. Complete each question from the exact method, header, status, or body shown.

## Notes to keep

- Record each task number, the exact command or interface action, and the evidence that supports your answer.
- Replace example placeholders with the values provided by this room; do not test systems outside the lab.

## Reference

[Find the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22HTTP%20in%20Detail%22)
