# Shadow Trace

**Room:** Shadow Trace  
**Sample examined:** `windows-update.exe`  
**Status:** Completed

## Overview

This write-up records my analysis of `windows-update.exe` in the Shadow Trace lab and my review of the PowerShell and Chrome alerts. I used PEStudio to inspect the binary's file information, strings, and imported libraries. I decoded the alert data to identify the URLs without running the executable, command, or script.

The answers below are the results accepted by the room. The notes explain where I found each result and what it shows.

## Learning goals

- Inspect a Windows executable without launching it.
- Calculate a SHA-256 file hash.
- Use PEStudio's file-header, strings, libraries, and imports views.
- Identify URLs and domain indicators in extracted strings.
- Decode Base64 and character-code data from alerts.
- Distinguish a download-and-execute command from a browser download.

## Practical: analyze `windows-update.exe`

### Start the lab and open PEStudio

I started the lab machine and waited for the VM to load on the right side of the split screen. The file was located at:

```text
C:\Users\DFIRUser\Desktop\windows-update.exe
```

To get to PEStudio, I opened **DFIR Tools** on the VM desktop, opened the **pestudio** folder, and launched the **pestudio** application. I loaded the lab file from the Desktop path above. PEStudio showed the sample as read-only. I did not run it.

### Check the architecture

In PEStudio's left navigation tree, I opened **file-header**. The file-header entry identified an executable with a 64-bit architecture, and the bottom status bar showed `cpu > 64-bit`. The subsystem was listed as console.

**Result:** `64-bit`

### Calculate the SHA-256 hash

I used Command Prompt and supplied the full path to the Desktop file. This meant the command did not depend on which folder Command Prompt was currently in:

```cmd
certutil -hashfile "C:\Users\DFIRUser\Desktop\windows-update.exe" SHA256
```

The output was:

```text
b2a88de3e3bcfae4a4b38fa36e884c586b5cb2c2c283e71fba59efdb9ea64bfc
```

A SHA-256 hash is a fingerprint for this exact file. It can be used to compare the sample with another copy or search for existing analysis.

### Inspect strings and find the URL

In PEStudio, I selected **strings (count > 1324)** in the left navigation tree. The strings appeared in the table on the right. I read the `value` column and used the offsets to follow nearby strings; I did not need the browser's Ctrl+F shortcut.

At offset `0x00007288`, I found:

```text
http://tryhatme.com/update/security-update.exe
```

This is the URL embedded in the executable. Its hostname is `tryhatme.com`.

### Follow the nearby strings to the domain IOC

I continued down the strings table around the URL's offset. The nearby values included:

| Offset | String |
|---|---|
| `0x00007418` | `external-attacker.thm` |
| `0x00007448` | `Failed to connect to external-attacker.thm:25` |
| `0x00007478` | `Connected to external-attacker.thm:25 successfully.` |
| `0x000074C0` | `responses.tryhatme.com` |
| `0x000074E0` | `C:\Windows\System32\drivers\etc\hosts` |

The requested domain IOC is `responses.tryhatme.com`. These are strings embedded in the file. Their presence gives leads for investigation; the strings alone do not prove that the binary made a successful connection during this static analysis.

### Decode the Base64 string

At offset `0x00007330`, another string contained `tryhatme.com/` followed by Base64 data. I copied only the text after the slash and decoded it. The decoded room flag was:

```text
THM{you_g0t_some_IOCs_friend}
```

### Check the socket library

I reviewed PEStudio's **libraries** and **imports** sections. The binary imports `WS2_32.dll`, identified as the Windows Socket Library. This indicates that the program can use Windows socket functionality; an import does not by itself prove that a particular network operation ran.

## Practical: review the supplied alerts

The room also provides alerts with obfuscated URLs. I decoded the embedded data as text and did not run the alert command or JavaScript.

### PowerShell alert

The PowerShell alert contains a Base64 value inside a `DownloadString` expression. Decoding that value gives:

```text
https://tryhatme.com/dev/main.exe
```

The command uses `DownloadString` to retrieve content and `IEX` to pass the retrieved content to PowerShell for execution. That combination describes a download-and-execute pattern.

### Chrome alert

The Chrome alert builds a URL from decimal character codes. Converting the values to characters gives:

```text
https://reallysecureupdate.tryhatme.com/update.exe
```

The JavaScript fetches that URL, turns the response into a Blob, and triggers a browser download named `test.txt`. In the shown code, the response is saved as a file; the code does not execute the downloaded file.

## Answers recorded from the room

| # | Question | My answer |
|---:|---|---|
| 1 | What is the architecture of the binary file `windows-update.exe`? | **`64-bit`** |
| 2 | What is the SHA-256 hash of `windows-update.exe`? | **`b2a88de3e3bcfae4a4b38fa36e884c586b5cb2c2c283e71fba59efdb9ea64bfc`** |
| 3 | Identify the URL within the file to use it as an IOC. | **`http://tryhatme.com/update/security-update.exe`** |
| 4 | With the URL identified, can you spot a domain that can be used as an IOC? | **`responses.tryhatme.com`** |
| 5 | Input the decoded flag from the suspicious domain. | **`THM{you_g0t_some_IOCs_friend}`** |
| 6 | What library related to socket communication is loaded by the binary? | **`WS2_32.dll`** |

### Alert questions

| Question | Answer |
|---|---|
| What is the malicious URL from the alert triggered by `powershell.exe`? | **`https://tryhatme.com/dev/main.exe`** |
| What is the malicious URL from the alert triggered by `chrome.exe`? | **`https://reallysecureupdate.tryhatme.com/update.exe`** |
| What is the name of the file saved in the alert triggered by `chrome.exe`? | **`test.txt`** |

## Key takeaways

- PEStudio can show executable metadata, extracted strings, and imports without running the sample.
- The file-header view showed the architecture; the strings table exposed the URL, domain, and encoded value; the imports view showed the socket library.
- Reading nearby strings by offset gave context for the separate domain IOC and the references to port 25 and the Windows hosts file.
- Base64 and character-code values can be decoded as text without executing the commands or scripts that contain them.
- The PowerShell alert describes retrieving content and passing it to `IEX`; the Chrome alert describes fetching content and saving it as `test.txt`.
- A hard-coded URL, an imported library, or a log string is an investigative lead. Interpret it with the surrounding evidence.

---

<p align="center">Author<br><strong>Gresa Hisa</strong></p>
