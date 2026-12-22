# Casing the Joint — TryHackMe Write-Up

## Room Overview

This room uses network reconnaissance to identify exposed services, inspect their banners, discover a UDP relay message, and use the disclosed port-knock sequence to reach a service hidden behind a firewall.

The work was completed in the authorized TryHackMe lab environment. The target IP changes between deployments, so replace `<TARGET_IP>` in the commands below with the machine IP shown in the room.

## Objectives

- Identify the TCP services exposed by the target.
- Check the version reported on TCP port 8080.
- Read the banner from the Techo-relay service on TCP port 3000.
- Query the relay beacon on UDP port 40311.
- Use the port-knock sequence in the correct order.
- Connect to the newly opened TCP service and record its flag.

## 1. Initial TCP Scan

I started with a default Nmap scan:

```bash
nmap <TARGET_IP>
```

Nmap's default scan checks the most common TCP ports. The room confirmed that **4 TCP ports** were open in the initial scan.

**Answer:** `4`

A compact output excerpt looks like this; the exact service names and versions can vary:

```text
PORT     STATE SERVICE
22/tcp   open  ssh
80/tcp   open  http
3000/tcp open  ...
8080/tcp open  ...
```

The initial scan gives a useful first map, but it does not reveal every possible service. I used the room's clues to inspect specific ports next.

## 2. Check the Service Version on TCP 8080

I asked Nmap to identify the service version on port 8080:

```bash
nmap -sV -p 8080 <TARGET_IP>
```

- `-sV` probes the service to identify its version.
- `-p 8080` limits the scan to the relevant port.

The service reported version **1.6.1**.

**Answer:** `1.6.1`

## 3. Read the Techo-relay Banner on TCP 3000

I connected directly to port 3000 with netcat:

```bash
nc <TARGET_IP> 3000
```

The relay returned a banner containing a flag. The confirmed value was:

**Answer:** `THM{b4nd1t_c0mms_l3ak3d}`

Netcat needs both the target host and port. If it reports that a port is missing, check that the command includes `3000` after the target IP.

## 4. Query the UDP Relay Beacon on Port 40311

The relay clue pointed to UDP port 40311. I queried that specific UDP port with Nmap:

```bash
sudo nmap -sU -sV -p 40311 <TARGET_IP>
```

- `-sU` selects UDP scanning.
- `-sV` requests service identification and can display a response from the service.
- `-p 40311` limits the scan to the beacon port.

UDP scans can take longer than a basic TCP scan because UDP has no connection handshake; a lack of response can leave Nmap waiting or retrying. Scanning only port 40311 avoids spending time on unrelated UDP ports.

The relay broadcast the port-knock sequence:

**Answer:** `24,12,2026`

## 5. Send the Port-Knock Sequence

A port knock is a series of connection attempts to selected ports. The order matters. I sent one Nmap probe to each port in sequence:

```bash
for p in 24 12 2026; do
  nmap -Pn -n --max-retries 0 -p "$p" <TARGET_IP>
done
```

The important part is that the ports are contacted in this exact order:

1. TCP 24
2. TCP 12
3. TCP 2026

The scan results for those knock ports may show them as closed. That is expected: the purpose of the attempts is to deliver the sequence to the firewall. After the valid sequence, the firewall allows access to the gated service.

## 6. Verify the Newly Opened Port

I checked the port identified by the relay:

```bash
nmap -Pn -p 1225 <TARGET_IP>
```

After the successful knock, the room showed **1225/tcp open**.

**Answer:** `1225`

## 7. Connect to the Uncovered Service

I connected to the newly accessible service:

```bash
nc <TARGET_IP> 1225
```

The service returned the final flag:

**Answer:** `THM{f0und_th3_w4y_1n}`

## Confirmed Answers

| Room question | Confirmed answer |
|---|---|
| How many TCP ports were open on the initial Nmap scan? | `4` |
| What version string does the service on port 8080 report? | `1.6.1` |
| What flag does the Techo-relay service on port 3000 reveal in its banner? | `THM{b4nd1t_c0mms_l3ak3d}` |
| What is the port-knock sequence broadcast on UDP 40311? | `24,12,2026` |
| Which TCP port opens after a successful knock? | `1225` |
| What is the final flag from the uncovered service? | `THM{f0und_th3_w4y_1n}` |

## Key Takeaways

- A default Nmap scan is a useful first step, but it does not cover all ports or protocols.
- TCP and UDP need different scan options. UDP probes can be slow because silence is ambiguous.
- Service banners and version probes can reveal useful information that a port list alone does not show.
- Port-knocking depends on the correct sequence and timing. Here, the relay exposed the sequence over UDP, and the ordered probes opened TCP 1225.
- Use the target IP assigned to the active lab deployment; do not reuse an IP from an older session.

---

Author | Gresa Hisa
