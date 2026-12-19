# Nmap: The Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**What does a saved Nmap result establish?**

## Evidence review

1. Read the report date, observation point and transport before the port table. Record the number together with its protocol. TCP and UDP can use the same number independently.
2. Compare state, reason and service label. A conventional port name is weaker evidence than the host’s current service inventory. Preserve any ambiguity in the original state.

## Reading a port state

> **Illustrative evidence** · A saved report labels a TCP port filtered and another closed.

1. Read the transport and state columns together in the existing report. A TCP result cannot establish the state of UDP at the same number.
2. Locate the reason field and compare it with the corresponding packet timestamp. A reset is a positive observation while silence has multiple explanations.
3. Review firewall decisions at that timestamp from the same network segment. Distinguish an explicit deny from an unobserved response.

**Interpretation** — Record closed only where the report supports it. Preserve filtered when policy or packet loss prevents a stronger conclusion.

## Assessment

> **Potential impact** · A guessed service identity can send remediation work to the wrong team.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Reconcile report labels with managed listener and software inventories before assigning ownership. |

## Retest

Check a known listener, a closed port and a deliberately filtered record. Each conclusion should cite its own supporting observation.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
