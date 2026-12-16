# Networking Secure Protocols

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

secure network protocols and their plaintext alternatives. Explains how encryption and secure alternatives protect network communication. It covers TLS, secure web and email protocols, SSH, and VPN concepts.


## Tools and how to use them

lesson protocol diagrams; Wireshark if a capture is supplied.

## Room workflow

1. For each service, identify the insecure protocol and its protected counterpart (for example HTTP/HTTPS, FTP/SFTP, Telnet/SSH, or email variants).\n2. Record transport and common port only as stated in the lesson, and note what TLS protects.\n3. Compare encryption in transit with application authentication and endpoint security; TLS does not guarantee a trustworthy site.\n4. If a capture is supplied, filter to the protocol and inspect whether content is readable or protected.\n5. Answer by matching the threat (credential sniffing, tampering, impersonation) to the appropriate protocol/control.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Networking%20Secure%20Protocols%22)
