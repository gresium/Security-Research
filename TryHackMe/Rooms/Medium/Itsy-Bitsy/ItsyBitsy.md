# ItsyBitsy

| | |
|---|---|
| **Platform** | TryHackMe |
| **Room** | [ItsyBitsy](https://tryhackme.com/room/itsybitsy) |
| **Category** | SOC, log analysis |
| **Tools** | Kibana (Elastic), KQL |
| **Status** | Completed, 31.12.2026 |

---

## Summary

An IDS alert pointed to possible C2 communication from a user's machine. The HTTP connection logs in Kibana show that the host `192.166.65.54` used **bitsadmin**, a legitimate Windows tool, to download a file from **Pastebin**.

**Investigation path**

```
IDS alert > connection_logs > rare source IP > bitsadmin > pastebin.com > secret.txt
```

---

## How I got there

The alert only said that a machine might be talking to a C2 server. It did not say which machine, which program or which site. So I worked through four questions in this order:

1. **Where are the logs?** Get the right time range.
2. **Who is it?** Find the machine that behaves differently.
3. **What did it do?** Read that machine's requests.
4. **What did it download?** Follow the URL.

### Step 1: Getting the logs to show up

**What I wanted:** all events from March 2022.

**What happened:** I opened **Discover** with the `connection_logs` index and got "No results match your search criteria". It looked like the lab was broken, but the time range was the problem. Kibana only shows the last 15 minutes by default, and these logs are from 2022.

It took me a few tries to fix:

| What I tried | What happened | What I learned |
|---|---|---|
| Left it on "Last 15 minutes" | No results | The logs are old, so the range has to go back to 2022 |
| Start date March 31, 2022 | No results | All the logs are from before March 31 |
| Typed the date into the search bar | Syntax error | The search bar is for KQL queries, not for dates |
| Start date March 1, 2022 in the date picker | **1,482 hits** | This is the right range |

The setting that worked, in the date picker under **Absolute**:

```
Mar 1, 2022 @ 00:00:00.000
```

The end date was still "now". That does not change the count, because my second try showed that there is nothing from March 31 onwards.

> **Answer 1:** Events in March 2022: `1482`

### Step 2: Finding the suspicious machine

**What I wanted:** one machine out of 1,482 events. Reading them one by one would take too long.

**What I did:** I clicked `source_ip` in the field list on the left. This field shows which machine sent each request, and Kibana lists the most common values with percentages.

**What I saw:** one IP address made nearly all of the traffic. The other, `192.166.65.54`, appeared only rarely.

**What that told me:** the busy address is what normal traffic looks like here. The rare one is different, so I checked it first. I clicked the **+** next to it to show only its events, which does the same as this query:

```
source_ip : "192.166.65.54"
```

Being rare does not make it guilty yet. The proof comes in the next step.

> **Answer 2:** Suspected user's IP: `192.166.65.54`

### Step 3: Reading what the machine did

**What I wanted:** proof that this machine did something suspicious.

**What I did:** with only a few events left, I opened one with the arrow on its left and read its fields. Three of them tell the story:

| Field | Question it answers | Value |
|---|---|---|
| `user_agent` | Which program sent the request? | `bitsadmin` |
| `host` | Which site did it contact? | `pastebin.com` |
| `uri` | Which page on that site? | `/yTg0Ah6a` |

**The program.** I opened the surrounding documents to compare it with other traffic. The events next to it all said `Mozilla/5.0`, which is what a browser sends. This one said `bitsadmin`. That is a Windows command-line tool for background downloads, so nobody was simply browsing the web here. Attackers like it because it is already on the machine and does not look like malware.

> **Answer 3:** Windows binary: `bitsadmin`

**The site.** Pastebin is a public site for sharing text. A Windows download tool fetching something from there is unusual. For an attacker it is useful, because the site is well known and often not blocked.

> **Answer 4:** Filesharing site: `pastebin.com`

**The full URL.** The log splits the address into two fields. I first thought `/yTg0Ah6a` was encoded and had to be decoded, but it is only the ID that Pastebin gave this paste. Putting both parts together gives the address:

```
pastebin.com  +  /yTg0Ah6a  =  pastebin.com/yTg0Ah6a
```

> **Answer 5:** Full C2 URL: `pastebin.com/yTg0Ah6a`

### Step 4: Finding the file

**What I wanted:** the name and content of the downloaded file.

**What happened:** I looked for the file in Kibana and could not find it. That makes sense, because these logs only record that a request was made, when, and to which address. They do not store the file.

**What I did:** I opened the URL from step 3 in my browser. The paste was still online:

- The **title** of the paste is the file name.
- The **text** in the paste is the secret code.

> **Answer 6:** File accessed: `secret.txt`
>
> **Answer 7:** Secret code: `THM{SECRET__CODE}`

**Note:** I opened the link directly because the paste was made for this room. In a real case, only open a C2 link from an isolated sandbox.

### Putting it together

On March 10, 2022 at 12:23:11, the machine `192.166.65.54` used `bitsadmin` to request `pastebin.com/yTg0Ah6a`. The server answered with status 200, so the request worked. The rare IP address, the unusual program and the public paste site could each be harmless alone. Together they explain the IDS alert.

---

## Answers

| Question | Answer |
|---|---|
| Events in March 2022 | `1482` |
| Suspected user's IP | `192.166.65.54` |
| Windows binary | `bitsadmin` |
| Filesharing site | `pastebin.com` |
| Full C2 URL | `pastebin.com/yTg0Ah6a` |
| File accessed | `secret.txt` |
| Secret code | `THM{SECRET__CODE}` |

---

## Key event

| Field | Value |
|---|---|
| Time | Mar 10, 2022 @ 12:23:11.924 |
| `source_ip` | `192.166.65.54` |
| `destination_ip` | `104.23.99.190` |
| `destination_port` | `80` |
| `host` | `pastebin.com` |
| `uri` | `/yTg0Ah6a` |
| `method` | `HEAD`, with a `GET` request at the same time |
| `user_agent` | `bitsadmin` |
| `status_code` | `200` |

The `HEAD` request asks for information about a file, and the `GET` request downloads it. BITS normally works in this order.

---

## MITRE ATT&CK

| Technique | Name | Evidence |
|---|---|---|
| [T1197](https://attack.mitre.org/techniques/T1197/) | BITS Jobs | `bitsadmin` in the user agent |
| [T1105](https://attack.mitre.org/techniques/T1105/) | Ingress Tool Transfer | File downloaded from an external site |
| [T1102](https://attack.mitre.org/techniques/T1102/) | Web Service | Pastebin used as the C2 server |

---

## Detection and response

**Detect:** search for this tool in the HTTP logs:

```
user_agent : *bitsadmin*
```

This is easy to avoid, because a user agent can be changed. Also monitor process creation for `bitsadmin.exe` on the endpoints.

**Respond**
- Isolate `192.166.65.54` and check which process started `bitsadmin`.
- Search the logs for other hosts that contacted the same URL.
- Block the full URL, or Pastebin as a whole if the business does not need it. Do not rely on blocking the destination IP, because large sites share addresses with other services.

---

## Lessons learned

- Check the time range first when Kibana shows no results.
- Look at the rare values, not only the most common ones.
- A legitimate tool and a well-known site can still be part of an attack.
- Network logs show that a file was requested, not what was in it.

---

<p align="center">Author | Gresa Hisa</p>
