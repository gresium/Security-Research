# Day 07 — Home (Page) Alone

**Room:** Web fundamentals  
**Status:** Completed

---

## Objective

I inspected the suspicious holiday portal from the browser, the page source, and the network exchange. Each view showed a different part of how the site worked.

## 1. Look at the page and its source

The rendered page showed what a visitor could see. I compared it with the underlying HTML to understand the page structure and the form fields. CSS controlled the visual layout; JavaScript could add behaviour in the browser.

Reading the source is useful, but it does not show every decision made by the server. I used the network view as well to see what the browser actually requested and what it sent.

## 2. Understand the network exchange

I used the browser's developer tools to inspect requests and responses. DNS resolves the site's domain name to an IP address. HTTP carries the browser's request to the server and the server's response back.

A `GET` request commonly retrieves a page or resource. A form can submit data with `POST`. I checked the request method, destination, headers, and response status to understand the exchange instead of judging the site only by its appearance.

## 3. Connect the parts

HTML explains what the form contains; the network request shows where the browser sends it; the response shows how the server replied. Those details help reveal behaviour that is not obvious from the page's visual design.

## What I learned

A website is more than the screen rendered in the browser. The source and network requests provide evidence about forms, destinations, and data flow, while the server's response shows what happened after a request.

---

<div align="center">

**Author / Gresa Hisa**

</div>
