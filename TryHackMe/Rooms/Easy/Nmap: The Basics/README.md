# Nmap: The Basics

**Difficulty:** Easy
**Platform:** TryHackMe

## What the room teaches

A beginner lab on host discovery, port scanning, and reading Nmap's output. The point is to identify reachable services and use scan options deliberately, rather than treating a port list as the final result.

## Tools

- **Nmap** on the TryHackMe AttackBox or your own lab machine: sends probes and reports host/port state, service versions, and selected script results.
- **TryHackMe target machine:** the only authorized scan target for this room.

## Walkthrough workflow

1. Start the room's target and wait until TryHackMe reports it is ready. Copy its IP address.
2. Check reachability with `ping -c 4 <TARGET_IP>`. A missing ping reply does not prove the host is down; ICMP may be filtered.
3. Scan the lab target's common ports: `nmap <TARGET_IP>`. Note open, closed, and filtered states.
4. Scan every TCP port when the task calls for it: `nmap -p- <TARGET_IP>`. If a port is found, inspect it directly with `nmap -p <PORT> -sV <TARGET_IP>`.
5. Use `-sV` to request service/version detection and `-sC` for Nmap's default scripts when the room asks for service detail: `nmap -sC -sV -p <PORTS> <TARGET_IP>`.
6. Save useful output with `nmap -oN scan.txt <TARGET_IP>`. Compare the command options with the output and answer the room tasks from evidence.

## How to read the results

- **open:** a service accepted a connection.
- **closed:** the host responded, but no service is listening on that port.
- **filtered:** probes did not establish whether the port is open, often because of a firewall.
- Service/version detection is a best-effort fingerprint, not proof of the exact software build.

Only scan the target supplied by the room. Replace placeholders such as `<TARGET_IP>` and `<PORTS>` with the room's values.

## Scan sequence and result reading
Start with a targeted scan of the room host and save output. Use `nmap -sC -sV TARGET` to run default scripts and version detection where allowed; use `-p-` only when the task requests all TCP ports. Interpret `open`, `closed`, and `filtered` distinctly. A service/version line is a lead for research, not proof of a vulnerability. After finding a service, choose a focused next step—documentation, a safe script, or manual connection—and keep the scan output as evidence.

## Practical analysis workflow

Start by identifying the lab interface, target address, and whether the task uses live traffic or a supplied capture. Establish a normal baseline first. Then vary one factor at a time—destination, protocol, port, flag, or filter—and compare the resulting packets or command output. Preserve the exact command and relevant output so the finding can be repeated.

When a result is unexpected, check name resolution, routing, interface selection, local firewall behavior, and whether the target is reachable before changing scan options. Explain what the evidence proves and what it does not prove: a filtered port does not establish that a service is absent, and a single response is not a complete inventory.
