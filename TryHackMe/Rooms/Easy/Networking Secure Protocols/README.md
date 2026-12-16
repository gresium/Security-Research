# Networking Secure Protocols

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Networking Secure Protocols](https://tryhackme.com/room/networkingsecureprotocols)

## What you learn

This room examines how TLS, SSH, and VPNs protect network traffic at different layers. It compares secure protocols with plaintext alternatives and explains what encryption can and cannot guarantee.

## Room workflow

1. For each protocol example, identify the communication being protected and the relevant OSI/TCP-IP layer.
2. Compare the plaintext service with its secure counterpart as described in the lesson; explain which data or credentials an observer could read without encryption.
3. For TLS, distinguish encryption in transit from server identity verification. A secure connection depends on validating certificates and configuring the protocol correctly.
4. For SSH, identify how it protects remote administration and why it is preferred to Telnet for interactive shell access.
5. For VPN scenarios, identify the tunnel endpoints and which traffic is carried through the tunnel; a VPN does not automatically make the destination or endpoint trustworthy.
6. Use the room's diagrams and knowledge checks to match each threat to the appropriate protection, and note any residual risk.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/networkingsecureprotocols)
- [TryHackMe Networking module](https://tryhackme.com/module/networking)