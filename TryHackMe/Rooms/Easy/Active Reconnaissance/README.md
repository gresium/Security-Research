# Active Reconnaissance

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Active Reconnaissance](https://tryhackme.com/room/activerecon)

## What you learn

This room practises direct information gathering with a browser, ping, traceroute, telnet, and netcat. It covers reachability, network hops, service banners, and why active probes can appear in target logs.

## Tools

- TryHackMe AttackBox and the deployed target VM
- Browser developer tools
- `ping`, `traceroute` / `mtr`, `telnet`, and `nc`

## Room workflow

1. Launch the AttackBox and the VM attached to the practical task. Use the machine card's `MACHINE_IP` wherever the task asks you to probe the lab.
2. Use `ping -c 10 MACHINE_IP` in the reachability task. Record packet loss and TTL; a missing reply may mean filtering, not that the host is down.
3. Run the room's traceroute examples. Compare the paths and identify the final hop or number of intermediate routers exactly as the question asks.
4. Connect to the specified web port with `telnet MACHINE_IP 80` or the indicated netcat command. Send a valid HTTP request if prompted and inspect the returned banner or headers.
5. Use the browser and developer tools on the room website to inspect page source, response headers, JavaScript, and certificate details.
6. Keep each observation tied to the relevant task and target. The room's example public hostname is for the stated lesson; do not extend scans beyond the room's instructions.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/activerecon)
- [TryHackMe: Passive Reconnaissance](https://tryhackme.com/room/passiverecon)