# Tcpdump: The Basics

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

Capturing and inspecting network traffic from a terminal. You practise selecting an interface, narrowing packets with capture filters, and reading or saving PCAP evidence.

## Tools

- **tcpdump:** command-line packet capture and PCAP reader.
- **AttackBox terminal and room network/capture:** use the interface or capture file specified in the task.

## Walkthrough workflow

1. List available interfaces with `ip a` or `tcpdump -D`. Use the interface named by the room.
2. View a short live capture: `sudo tcpdump -i <INTERFACE> -nn`. The `-nn` option avoids resolving addresses and port numbers to names.
3. Limit the capture to a protocol or host, for example `sudo tcpdump -i <INTERFACE> -nn host <IP>` or `sudo tcpdump -i <INTERFACE> -nn port 53`.
4. Capture packets to a file: `sudo tcpdump -i <INTERFACE> -nn -w capture.pcap`. Stop with Ctrl+C when the task's traffic has been generated.
5. Read the saved file: `tcpdump -nn -r capture.pcap`. Add a filter after the filename when the question asks for specific packets.
6. Use verbose output (`-v`, `-vv`) when you need more protocol fields. Use `-A` or `-X` only when the task needs readable payload bytes.
7. Record the exact filter and the packet evidence behind each answer. Capture only in the provided lab.

## Filter syntax

Tcpdump uses **capture filters** (BPF), which select packets during capture or file reading. Examples include `host <IP>`, `src host <IP>`, `port 80`, and `tcp`. These differ from Wireshark display-filter syntax.

## Reference

[TryHackMe: Tcpdump - The Basics](https://tryhackme.com/room/tcpdump)