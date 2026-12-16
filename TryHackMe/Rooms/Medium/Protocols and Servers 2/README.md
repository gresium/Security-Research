# Protocols and Servers 2

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

protocol behavior and server interactions in network traffic. Builds on common network protocol knowledge and explores secure communication and protocol attack scenarios. It focuses on how encryption and protocol design affect traffic analysis.


## Tools and how to use them

room diagrams, supplied PCAP, Wireshark/tcpdump if provided.

## Room workflow

1. Identify the protocol/service and its client/server roles from the task.
2. Inspect the supplied exchange or capture and note ports, request/response direction, and whether content is encrypted.
3. Follow the relevant TCP stream in Wireshark and identify authentication, command, or data-transfer stages when visible.
4. Compare secure and insecure variants as the room asks; explain what an observer can infer or read.
5. Answer from the packet fields and protocol sequence, not from port number alone.
6. Record the protocol, evidence packet/stream, and security implication.

## Notes to keep

Record the task, the exact command/request, the result, and the evidence that supports your answer. Use only the assigned room assets and scope.

## Reference

[Official TryHackMe room](https://tryhackme.com/room/protocolsandservers2)
