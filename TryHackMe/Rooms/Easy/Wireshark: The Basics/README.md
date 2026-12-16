# Wireshark: The Basics

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

How to investigate packet-capture files: identify conversations, filter packets, follow a protocol exchange, and extract evidence from packet details and streams.

## Tools

- **Wireshark:** opens the provided PCAP, applies display filters, and decodes packet layers.
- **Provided PCAP files:** the evidence source for the tasks.

## Walkthrough workflow

1. Download/open the room's capture file in Wireshark. Start with the packet list and note the protocol, source, destination, and information columns.
2. Use **Statistics → Protocol Hierarchy** to see which protocols appear, and **Statistics → Conversations** to identify the busiest endpoints.
3. Apply display filters to narrow the capture. Examples: `dns`, `http`, `tcp`, `ip.addr == <IP>`, or `tcp.port == <PORT>`.
4. Select a relevant packet and expand the middle **Packet Details** pane. Read the Ethernet/IP/TCP or application layer fields to answer questions.
5. For a TCP conversation, right-click a packet and choose **Follow → TCP Stream**. Check both directions and note any credentials, paths, or transferred text that the task asks you to find.
6. For HTTP objects, use **File → Export Objects → HTTP** if the capture and task call for recovering a transferred file. Preserve the original capture and record the packet/stream that supports each answer.
7. Clear or refine the display filter between questions; a filter hides packets from view but does not remove them from the capture.

## Useful filter reminders

- `dns.qry.name` — DNS query names.
- `http.request` — HTTP requests.
- `ip.src == <IP>` / `ip.dst == <IP>` — traffic direction.
- `tcp.stream eq N` — one TCP stream number.

## Reference

[TryHackMe: Wireshark - The Basics](https://tryhackme.com/room/wireshark)