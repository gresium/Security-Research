# Wireshark: The Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How do you recover the exact frame that supports an answer?**

## Evidence review

1. Open Exercise.pcapng rather than the demonstration file. Record the total packet count before filtering. Select a frame and expand the protocol tree. Clicking a field highlights the corresponding bytes.
2. Compare the frame number, TCP stream index and HTTP transaction link. A stream can hold several requests. Clear the display filter when following a reference to a packet excluded by the current view.

**Estimated time:** 60 minutes

## Overview

This room teaches the fundamentals of packet capture analysis: navigate Wireshark, dissect packets by protocol layer, move through a capture, and apply display filters to isolate relevant traffic.

## Tools and room files

- **Wireshark**, provided in the lab environment.
- **`http1.pcapng`** to follow the screenshots and reproduce the demonstrations.
- **`Exercise.pcapng`** to answer the room’s questions. Confirm you have opened the exercise capture before recording answers.
- Start the lab machine and use the split-screen view if the desktop is not visible.

## Task-by-task workflow

### 1. Introduction

Start the lab machine. The room provides two capture files with different purposes; use the exercise capture for the question set.

### 2. Tool overview

Orient yourself around the three main panes:

1. **Packet List:** one row per captured frame, with summary columns such as time, source, destination, protocol, and info.
2. **Packet Details:** expandable protocol layers for the selected frame.
3. **Packet Bytes:** raw bytes, with the selected field highlighted.

Click a packet and expand its layers to connect the summary to the decoded fields.

### 3. Packet dissection

Inspect the encapsulation from the link layer upward, for example Ethernet, IP, TCP/UDP, and the application protocol. Select a field in Packet Details to see its corresponding bytes. Answer with the exact field and packet evidence requested by the task.

### 4. Packet navigation

Use the packet number, timestamps, and navigation controls to move through the capture. Compare adjacent packets in the same exchange to understand request/response order. Use **Statistics** views only when they help identify protocols or conversations relevant to a question.

### 5. Packet filtering

Display filters hide non-matching packets without deleting them from the capture. Start with protocol filters, then narrow to a field or address. Examples:

```text
http
dns
tcp
ip.addr == 10.10.10.10
tcp.port == 80
http.request
```

Replace example addresses and ports with values observed in the room capture. Use the filter bar’s validation indicator; clear the filter when a later question requires a broader view.

### 6. Conclusion and answer recording

For each answer, save the capture name, packet number or stream, field name, and observed value. This makes the answer traceable and prevents confusing the demonstration file with `Exercise.pcapng`.

## Useful navigation tips

- Right-click a packet and choose **Follow → TCP Stream** when a question requires the complete TCP conversation.
- A display filter changes what is shown, not the underlying capture.
- Packet colors are coloring rules; verify the decoded fields rather than inferring a protocol from color alone.

## Why Follow Stream shows several answers

> **Illustrative evidence** · One TCP stream contains two HTTP/1.1 requests and two replies.

1. Open Exercise.pcapng and apply `http.request`. Select the request whose Host and URI match the question. Record its frame number and TCP stream.
2. Expand Hypertext Transfer Protocol and look for the response frame reference. Remove the filter before navigating because replies lack request fields.
3. Use Go → Go to Packet to open the linked frame. Check status and content type. Follow HTTP Stream only when you need the surrounding conversation.

**Interpretation** — If two requests share a stream, match both frame pairs independently. A missing body can indicate a HEAD response, a 304 or incomplete capture.

## Assessment

> **Potential impact** · A screenshot of a stream without a frame reference can associate the wrong response with a request.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Record capture filename, request frame, response frame and decoded field together. |

## Retest

Reopen the unfiltered capture and navigate directly to both frame numbers. Confirm the transaction and field without relying on packet colour.

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
