# Day 07 — Home (Page) Alone

**Room:** Web fundamentals  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I inspected the suspicious holiday portal from three views: the page a user sees, the code that builds it, and the network requests used to load and submit it.

## What I inspected

- **HTML** defines the page structure and its form.
- **CSS** controls the appearance and layout.
- **JavaScript** adds behavior in the browser.
- **DNS** resolves a domain name to an IP address.
- **HTTP** carries requests from the browser and responses from the server.

I compared the visible portal with its source and the request view. This makes it easier to see what the page is doing behind the interface. A `GET` request retrieves a resource; a form submission can send data with `POST`. HTTP headers add context to the exchange, while the status code tells me how the server responded.

## What I took away

The page shown in a browser is only one part of a web application. Looking at its source and network traffic can reveal forms, destinations, and data being sent that are not obvious from the visual page alone.

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
