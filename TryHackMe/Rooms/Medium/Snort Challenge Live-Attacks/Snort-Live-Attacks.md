# Snort Challenge - Live Attacks | TryHackMe

**Room:** [Snort Challenge - Live Attacks](https://tryhackme.com/room/snortchallenges2)
**Category:** Blue Team | Network Security | Intrusion Prevention
**Tools:** Snort 2 (sniffer mode and IPS mode) | `grep` | `awk` | `sort` | `uniq`
**Status:** Completed | 6 of 6 questions

---

## Summary

In this room I stopped two attacks while they were running. I listened to the traffic, found the port that was being used, wrote a rule to block it and ran Snort as an Intrusion Prevention System (IPS). After more than a minute of successful blocking, a flag appeared on the desktop.

| Scenario | Attack | Protocol and port | Direction of the connection |
|---|---|---|---|
| 1 | Brute force against SSH | TCP 22 | Attacker → target |
| 2 | Reverse shell | TCP 4444 | Target → attacker |

The two scenarios show two different stages of an attack. In the first, the attacker tries to **get in**. In the second, the attacker is **already in** and controls a machine from outside.

## Contents

1. [Background](#background)
2. [Scenario 1: Brute Force](#scenario-1--brute-force)
3. [Scenario 2: Reverse Shell](#scenario-2--reverse-shell)
4. [All Answers](#all-answers)
5. [Better Rules for a Real Network](#better-rules-for-a-real-network)
6. [Detection and Prevention](#detection-and-prevention)
7. [MITRE ATT&CK](#mitre-attck)
8. [What I Learned](#what-i-learned)

---

## Background

### IDS or IPS?

| | IDS | IPS |
|---|---|---|
| Stands for | Intrusion Detection System | Intrusion Prevention System |
| What it does | Reports an attack | Reports and **blocks** an attack |
| Position | Listens to the traffic | Sits in the middle of the traffic |
| Snort action | `alert` | `drop` or `reject` |
| Risk of a bad rule | A false alarm | Normal traffic gets blocked |

### The Snort modes I used

**1. Sniffer mode** shows packets live, without any rules. I used it to find the attack:

```bash
sudo snort -v -i eth0
```

**2. IPS mode** checks every packet against the rules and can block it:

```bash
sudo snort -c /etc/snort/snort.conf -q -Q --daq afpacket -i eth0:eth1 -A full
```

| Part | Meaning |
|---|---|
| `-c /etc/snort/snort.conf` | Main configuration, which also loads `local.rules` |
| `-q` | Quiet, no start text or statistics |
| `-Q` | Inline mode, needed to block packets |
| `--daq afpacket` | The module that lets Snort work inline |
| `-i eth0:eth1` | The two interfaces Snort sits between. Traffic only passes if Snort lets it through |
| `-A full` | Full alerts, saved in the default log folder |

### Three actions for a rule

| Action | What happens |
|---|---|
| `alert` | Packet passes, alert is created |
| `drop` | Packet is blocked and logged. The sender gets no answer |
| `reject` | Packet is blocked and logged. The sender is told that the connection was refused |

I used `drop`, because the attacker gets no response and learns nothing about the block.

### How I worked

I used the same four steps in both scenarios:

```
1. Listen        sniffer mode, find the service and port
2. Write         a drop rule for this traffic
3. Test          -A console, check that packets are dropped
4. Block         -A full, for more than a minute
```

---

## Scenario 1 | Brute Force

**Situation:** someone is trying many passwords against a service on the network. The task is to find the service and stop the attack.

### Step 1: Find the interfaces

```bash
ip -br a
```

This lists all network interfaces in short form. IPS mode needs two of them, here `eth0` and `eth1`.

### Step 2: Find the attack

I listened for 30 seconds and counted which connections appear most often:

```bash
sudo timeout 30 snort -v -q -i eth0 | grep " -> " | awk '{print $2,$3,$4}' | sort | uniq -c | sort -rn | head
```

| Part | Meaning |
|---|---|
| `timeout 30` | Stops Snort after 30 seconds |
| `snort -v` | Shows the packet headers |
| `grep " -> "` | Keeps only the lines with source and destination |
| `awk '{print $2,$3,$4}'` | Cuts out the time, leaves `SOURCE -> DESTINATION` |
| `sort \| uniq -c` | Puts equal lines together and counts them |
| `sort -rn \| head` | Most frequent first, top 10 only |

A brute force attack stands out, because it creates a large number of connections to the same port in a short time. Here it was **port 22**, the standard port of SSH.

### Step 3: Write the rule

```bash
echo 'drop tcp any 22 <> any any (msg:"SSH brute force blocked"; sid:1000001; rev:1;)' | sudo tee -a /etc/snort/rules/local.rules
```

| Part | Meaning |
|---|---|
| `drop` | Block and log |
| `tcp any 22` | TCP with port 22 on one side |
| `<>` | Both directions, so requests and responses are blocked |
| `any any` | Any IP and port on the other side |
| `msg` | Text shown in the alert |
| `sid` | Unique ID of the rule. Own rules start at 1000000 |

### Step 4: Test the rule

```bash
sudo snort -c /etc/snort/snort.conf -q -Q --daq afpacket -i eth0:eth1 -A console
```

With `-A console`, alerts appear directly in the terminal. Blocked packets are marked with `[Drop]`. I stopped the test with `Ctrl+C`.

### Step 5: Block the attack

```bash
sudo snort -c /etc/snort/snort.conf -q -Q --daq afpacket -i eth0:eth1 -A full
```

I left Snort running for more than a minute. The terminal stays empty, because `-q` hides the output and `-A full` writes the alerts to a file. Then the flag file appeared on the desktop.

### Questions

#### 1. Stop the attack and get the flag

**Answer:** `THM{81b7fef657f8aaa6e4e200d616738254}`

**How I got there:** the flag appeared after Snort had blocked port 22 for more than a minute.

#### 2. What is the name of the service under attack?

**Answer:** `SSH`

**How I got there:** the traffic goes to port 22, the standard port of SSH. SSH gives remote access to a machine, so a guessed password means direct control over it.

#### 3. What is the used protocol/port in the attack?

**Answer:** `TCP/22`

**How I got there:** the protocol and port are in the header of every packet in sniffer mode.

---

## Scenario 2 | Reverse Shell

**Situation:** the attacker already has access and controls a machine through an outgoing connection. The task is to find this connection and cut it.

### What is a reverse shell?

```
Normal shell:    Attacker ───────────▶ Target      usually blocked by the firewall
Reverse shell:   Attacker ◀─────────── Target      often allowed
```

In a normal shell, the attacker connects to the target. Firewalls usually block that. In a reverse shell, the target connects **out to the attacker**. Many firewalls check outgoing traffic less strictly, so the connection gets through.

### Step 1: Find the attack

This scenario runs on its own machine, so I checked the interfaces and the traffic again:

```bash
ip -br a
sudo timeout 30 snort -v -q -i eth0 | grep " -> " | awk '{print $2,$3,$4}' | sort | uniq -c | sort -rn | head
```

The suspicious traffic uses **port 4444**. No common service uses this port, but it is the default port of Metasploit for reverse shells.

### Step 2: Write the rule

```bash
echo 'drop tcp any 4444 <> any any (msg:"Reverse shell blocked"; sid:1000001; rev:1;)' | sudo tee -a /etc/snort/rules/local.rules
grep 4444 /etc/snort/rules/local.rules
```

The structure is the same as in Scenario 1, only the port is different. With `grep` I checked that the rule is in the file exactly once. `<>` matters here: it blocks the attacker's commands and the results that the target sends back.

### Step 3: Test the rule

```bash
sudo snort -c /etc/snort/snort.conf -q -Q --daq afpacket -i eth0:eth1 -A console
```

### Step 4: Cut the connection

```bash
sudo snort -c /etc/snort/snort.conf -q -Q --daq afpacket -i eth0:eth1 -A full
```

After more than a minute of blocking, the flag file appeared on the desktop.

### Questions

#### 1. Stop the attack and get the flag

**Answer:** `THM{0ead8c494861079b1b74ec2380d2cd24}`

**How I got there:** the flag appeared after Snort had blocked port 4444 for more than a minute.

#### 2. What is the used protocol/port in the attack?

**Answer:** `TCP/4444`

**How I got there:** the protocol and port are in the packet headers. A shell needs a reliable connection where nothing gets lost, which is why it uses TCP.

#### 3. Which tool is highly associated with this specific port number?

**Answer:** `Metasploit`

**How I got there:** 4444 is the default value of `LPORT` in many Metasploit payloads. Attackers who do not change it are easy to recognise.

---

## All Answers

| Scenario | # | Question | Answer |
|---|---|---|---|
| 1 | 1 | Flag | `THM{81b7fef657f8aaa6e4e200d616738254}` |
| 1 | 2 | Service under attack | `SSH` |
| 1 | 3 | Protocol and port | `TCP/22` |
| 2 | 1 | Flag | `THM{0ead8c494861079b1b74ec2380d2cd24}` |
| 2 | 2 | Protocol and port | `TCP/4444` |
| 2 | 3 | Tool | `Metasploit` |

---

## Better Rules for a Real Network

The rules above solve the lab, but they block a whole port for everyone. In a company, that would lock out the administrators too. These are examples of more precise rules. They were not needed for the lab.

**Block only the attacker:**

```
drop tcp <attacker IP> any -> $HOME_NET 22 (msg:"SSH blocked for attacker"; sid:1000010; rev:1;)
```

**Block only when there are too many attempts:**

```
drop tcp any any -> $HOME_NET 22 (msg:"SSH brute force"; flags:S; detection_filter:track by_src, count 5, seconds 60; sid:1000011; rev:1;)
```

| Part | Meaning |
|---|---|
| `flags:S` | Only packets that start a new connection (SYN) |
| `track by_src` | Counts separately for each source IP |
| `count 5, seconds 60` | The rule takes effect after more than 5 new connections within 60 seconds |

An admin who logs in once is not affected, while an automated attack is blocked.

**Limit of port rules:** an attacker can run a reverse shell on port 443, where it looks like normal HTTPS. A rule for port 4444 only stops attackers who keep the default. That is why it is also important to check which machines open outgoing connections, and where to.

---

## Detection and Prevention

| Attack | How to detect it | How to prevent it |
|---|---|---|
| SSH brute force | Many connections to port 22 from one source, many failed logins in `/var/log/auth.log` | SSH keys instead of passwords, MFA, `fail2ban`, SSH only through a VPN |
| Reverse shell | Outgoing connections to unusual ports, servers that contact unknown addresses | Allow only required outgoing traffic, EDR on all machines |

**After blocking a reverse shell, the incident is not over.** The attacker was already on the machine. The next steps would be to:

1. isolate the machine from the network
2. find and stop the process behind the connection
3. look for persistence, such as new users, cron jobs or services
4. find out how the attacker got in
5. change all passwords that were used on the machine

---

## MITRE ATT&CK

| Technique | ID | Seen in this room |
|---|---|---|
| Brute Force | T1110 | Many login attempts against SSH |
| Command and Scripting Interpreter | T1059 | Commands through the reverse shell |
| Non-Standard Port | T1571 | Connection over port 4444 |

---

## What I Learned

- An IDS reports an attack, an IPS stops it.
- `alert` lets the packet through, `drop` blocks it.
- IPS mode needs `-Q`, a DAQ module and two interfaces.
- Before writing a rule, I need to know what normal and suspicious traffic look like.
- Testing with `-A console` first shows at once whether a rule works.
- Outgoing traffic is as important as incoming traffic.
- Default ports give attackers away, but only if they do not change them.
- Blocking a whole port works in a lab. A real network needs more precise rules.

---

<p align="center">Author | Gresa Hisa</p>
