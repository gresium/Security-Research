# Day 20 — Toy to The World

**Room:** Toy to The World  
**Focus:** Race conditions  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I made one normal purchase in the training shop and checked the stock decrease. In Burp Suite's HTTP history, I found the checkout POST request and sent it to Repeater. I duplicated the request into a tab group and configured Repeater to send the requests in parallel, so they reached the stock-check/update logic at nearly the same time.

For the limited-edition SleighToy, the first parallel run did not drive stock negative, so I followed the task's instructed request count and repeated the process. I checked the order and stock pages after the requests completed. I then made a normal Bunny Plush order, captured that request, duplicated it in another tab group, sent in parallel, and rechecked stock. The flag appeared when the corresponding item stock became negative.

This is a time-of-check/time-of-use problem: multiple requests passed a check before the server committed the earlier update.

## Answers and findings

- - SleighToy negative-stock flag: `THM{WINNER_OF_R@CE007}`
- - Bunny Plush negative-stock flag: `THM{WINNER_OF_Bunny_R@ce}`

## What I learned

Race conditions is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
