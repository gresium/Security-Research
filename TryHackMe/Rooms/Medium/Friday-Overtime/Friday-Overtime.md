# Friday Overtime

| | |
|---|---|
| **Platform** | TryHackMe |
| **Room** | [Friday Overtime](https://tryhackme.com/room/fridayovertime) |
| **Category** | Cyber Threat Intelligence |
| **Tools** | DocIntel, sha1sum, VirusTotal, MITRE ATT&CK, CyberChef |
| **Status** | Completed, 31.12.2026 |

> Every malicious URL and IP address in this writeup is defanged. The samples were handled only inside the lab VM.

---

## Summary

SwiftSpend Finance opened a ticket with PandaProbe Intelligence and attached suspected malware samples. Starting from the hash of one DLL, the investigation identified the **MgBot** framework, a malicious download URL, a C&C server, and an Android spyware sample linked to the same IP address.

ESET attributes the MgBot campaign to **Evasive Panda** (also known as BRONZE HIGHLAND and Daggerfly), a Chinese-speaking APT group active since at least 2012.

**Pivot chain**

```
Ticket > samples.zip > pRsm.dll > SHA1 > MgBot > C&C IP > Android spyware
```

---

## Investigation

### 1. Who shared the malware samples?

**How I found it**

1. I first looked for the samples in the VM's file system, but they are not stored there.
2. Opening the machine IP in Chromium only showed the default CentOS page.
3. The **Log in - DocIntel** bookmark opens the ticket platform. The login is in the room's task text.
4. The ticket from SwiftSpend Finance contains the message and the `samples.zip` attachment. The sender's name is in the message.

**Answer:** `Oliver Bennett`

### 2. What is the SHA1 hash of pRsm.dll?

**How I found it**

1. Download `samples.zip` from the ticket, inside the VM.
2. Extract it with the password given in the ticket.
3. Hash the DLL, not the zip file:

```bash
cd ~/Downloads
unzip samples.zip
find . -iname "prsm.dll" -exec sha1sum {} \;
```

- `find . -iname` finds the file in any subfolder and ignores upper and lower case.
- `-exec sha1sum {} \;` runs `sha1sum` on the file it finds.
- The first 40 characters of the output are the hash.

**Why:** the hash identifies the exact file, so it can be looked up without running or uploading it.

**Answer:** `9d1ecbbe8637fed0d89fca1af35ea821277ad2e8`

### 3. Which malware framework uses these DLLs?

**How I found it**

1. Search Google for `pRsm.dll malware`.
2. This leads to ESET's report on the APT group Evasive Panda.
3. In the section **MgBot Plugins**, Table 2 lists `pRsm.dll` as one of the plugin DLLs.
4. To confirm it is the same file and not just the same name, compare the hash from step 2 with the **Files** table under **IoCs**. The SHA1 matches.

**Answer:** `MgBot`

### 4. Which MITRE ATT&CK technique is linked to pRsm.dll?

**How I found it**

1. Table 2 in the ESET report says what the plugin does: it captures input and output audio streams.
2. Recording audio is the technique **Audio Capture**, under the tactic Collection.
3. The [MITRE ATT&CK page for T1123](https://attack.mitre.org/techniques/T1123/) and the MITRE table at the end of the ESET report both fit.

**Answer:** `T1123`

### 5. What is the defanged download URL first seen on 2020-11-02?

**How I found it**

1. In the ESET report, open Table 1, the malicious download locations.
2. Go down the **First seen** column to `2020-11-02` and take the URL from that row.
3. Defang it fully with the **Defang URL** recipe in CyberChef:

| Original | Defanged |
|---|---|
| `http` | `hxxp` |
| `://` | `[://]` |
| `.` | `[.]` |

**Why it matters:** the domain belongs to Tencent. ESET considered two explanations for how malware arrived through legitimate software updates: a supply chain compromise or an adversary-in-the-middle attack.

**Answer:** `hxxp[://]update[.]browser[.]qq[.]com/qmbs/QQ/QQUrlMgr_QQ88_4296[.]exe`

### 6. What is the defanged IP of the C&C server first detected on 2020-09-14?

**How I found it**

1. In the ESET report, go to **IoCs** and open the **Network** table.
2. Find the row first seen on `2020-09-14`. Its details say it is an MgBot C&C server.
3. Defang the address by replacing each `.` with `[.]`.

**Answer:** `122[.]10[.]90[.]12`

### 7. What is the MD5 of the Android spyware on the same IP?

**How I found it**

1. The ESET report is from 2023, so it cannot contain a sample from June 2025. This needs a pivot from the IP address.
2. My first VirusTotal lookup only showed a **Detection** tab with every vendor "Unrated", which was no help.
3. The page for the IP address itself has a **Relations** tab, which lists the files linked to it: [VirusTotal relations](https://www.virustotal.com/gui/ip-address/122.10.90.12/relations).
4. In that list, look for the Android file that fits June 2025 and the spyagent family.
5. Open the file and copy the **MD5** from its **Details** tab. An MD5 has 32 characters, while the SHA-256 shown at the top of the page has 64.

**Answer:** `951F41930489A8BFE963FCED5D8DFD79`

**Assessment:** a shared IP address alone does not prove that Evasive Panda operates the Android spyware. The two dates are almost five years apart, and IP addresses get reassigned.

---

## Answers

| Question | Answer |
|---|---|
| Who shared the malware samples? | Oliver Bennett |
| SHA1 hash of `pRsm.dll` | `9d1ecbbe8637fed0d89fca1af35ea821277ad2e8` |
| Malware framework | MgBot |
| MITRE ATT&CK technique | T1123 |
| Defanged download URL (2020-11-02) | `hxxp[://]update[.]browser[.]qq[.]com/qmbs/QQ/QQUrlMgr_QQ88_4296[.]exe` |
| Defanged C&C IP (2020-09-14) | `122[.]10[.]90[.]12` |
| MD5 of the Android spyware | `951F41930489A8BFE963FCED5D8DFD79` |

---

## Indicators of Compromise

| Type | Indicator | Context |
|---|---|---|
| SHA1 | `9d1ecbbe8637fed0d89fca1af35ea821277ad2e8` | `pRsm.dll`, MgBot audio capture plugin |
| MD5 | `951F41930489A8BFE963FCED5D8DFD79` | Android spyware, spyagent family |
| IPv4 | `122[.]10[.]90[.]12` | MgBot C&C server |
| URL | `hxxp[://]update[.]browser[.]qq[.]com/qmbs/QQ/QQUrlMgr_QQ88_4296[.]exe` | Malicious download location |

---

## Recommendations

**Contain**
- Isolate the systems where the samples were found, and preserve memory and disk images before cleaning them.
- Block the C&C address at the firewall and the file hashes in the EDR.

**Investigate**
- Search proxy, DNS and firewall logs for the indicators above, going back as far as retention allows.
- Look for unexpected child processes and downloads started by software updaters.

**Recover**
- Rebuild affected hosts from trusted media.
- Reset credentials used on those hosts, because MgBot also has credential-stealing plugins.

**Prevent**
- Verify the digital signatures of software updates, and only allow updates over HTTPS.
- Do not treat a download as safe because it comes from a trusted domain.

---

## Lessons learned

- One hash can open up a whole investigation.
- A trusted domain does not make a file safe.
- An IP address is a lead, not proof of attribution.
- Defang indicators before sharing them.

---

## References

- [ESET: Evasive Panda APT group delivers malware via updates for popular Chinese software](https://www.eset.com/blog/en/research/evasive-panda-apt-group-malware-updates-popular-chinese-software/)
- [MITRE ATT&CK: T1123, Audio Capture](https://attack.mitre.org/techniques/T1123/)
- [VirusTotal: relations of the C&C address](https://www.virustotal.com/gui/ip-address/122.10.90.12/relations)

---

<p align="center">Author | Gresa Hisa</p>
