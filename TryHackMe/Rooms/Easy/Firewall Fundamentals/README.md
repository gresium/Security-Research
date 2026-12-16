# Firewall Fundamentals

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

Firewall purpose, packet filtering, rule direction, and how policy affects network access.

## Tools and how to use them

Use the guided firewall diagrams, rule examples, and any supplied lab interface. If the task provides a Linux firewall configuration, inspect it with the specified command (such as `iptables -L -n -v`); use Windows Defender Firewall only when the task specifies a Windows host.

## Room workflow

1. Identify the firewall type in each task: host-based or network-based, stateful or stateless.
2. Read a rule from top to bottom and record direction, protocol, source, destination, port, action, and rule order.
3. For each traffic scenario, match the packet fields to the rule and determine whether it is allowed or denied. Account for default policy and first-match behavior where the lesson describes it.
4. Compare inbound and outbound filtering; identify whether a rule protects a host, service, or network boundary.
5. If a lab asks you to inspect rules, use the supplied host and command, record the exact rule and counter/status, and do not change policy unless instructed.
6. Answer from the rule match and explain the impact of overly broad rules or an exposed management service.

## Notes to keep

Record the traffic tuple, matched rule, decision, and evidence. Keep any rule changes confined to the TryHackMe lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom+%22Firewall+Fundamentals%22)
