# Network Security Protocols

**Difficulty:** Medium  
**Platform:** TryHackMe

## What the room teaches

protocol threats, secure alternatives, and packet evidence. Explores protocols used to secure network communications and the risks of weak or misconfigured protocol choices. It covers secure alternatives and how protocols protect data in transit.


## Tools and how to use them

lesson materials, Wireshark/tcpdump if a capture is supplied.

## Room workflow

1. For each protocol in the task, record its purpose, transport/port, authentication method, and encryption status.\n2. Compare insecure cleartext services with secure replacements and identify what credentials/data an observer could see.\n3. If a PCAP is supplied, filter by the named protocol and follow its stream to inspect handshake and application data.\n4. Identify certificates/TLS parameters or weak protocol choices the task asks about; note that encryption does not ensure correct authorization.\n5. Answer from packet or lesson evidence and state the specific risk/control.\n6. Recommend modern secure protocols, TLS configuration, strong authentication, and decommissioning obsolete services.

## Notes to keep

Record each task, exact command/request, result, and evidence. Use only the room's assigned environment and stop after collecting the requested proof.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Network%20Security%20Protocols%22)
