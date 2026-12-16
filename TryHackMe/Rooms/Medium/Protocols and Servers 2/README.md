# Protocols and Servers 2

**Difficulty:** Medium  
**Platform:** TryHackMe  
**Room:** [Protocols and Servers 2](https://tryhackme.com/room/protocolsandservers2)

## What you learn

The room examines how cleartext protocols expose credentials and data, how sniffing and man-in-the-middle attacks work, and how TLS and SSH protect communication. The practical tasks use the attached lab to compare insecure traffic with encrypted alternatives and practise a password attack within the room scope.

## Tools

- TryHackMe AttackBox and attached lab machine
- Wireshark or tcpdump for packet inspection
- SSH client and the protocol utilities provided in the lab
- The room's supplied network capture or traffic

## Room workflow

1. Start the AttackBox and lab machine as directed. Confirm the target address and service details from the room before connecting.
2. In the sniffing task, inspect the supplied or generated traffic. Follow the relevant TCP stream in Wireshark and identify what is visible in cleartext, including any credentials the task asks you to find.
3. In the MITM task, follow the lab's prescribed topology and instructions. Observe how traffic can be intercepted or altered when a client does not authenticate the server or protect the connection.
4. Compare the insecure exchange with the room's TLS task. Verify the negotiated certificate and encryption behavior from the client or capture; encrypted payloads should not be treated as readable application data.
5. Use SSH in the secure-shell task and note how it provides an encrypted remote session. Use only the lab credentials and endpoints.
6. Complete the password-attack task only against the room service and with the supplied wordlist or inputs. Record the service, command, and evidence for each answer.

## Security takeaways

Prefer SSH for remote administration and correctly configured TLS for network services. Encryption protects traffic confidentiality, while certificate and host-key validation help prevent an attacker from impersonating the server.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/protocolsandservers2)
- [TryHackMe Protocols and Servers prerequisite](https://tryhackme.com/room/protocolsandservers)