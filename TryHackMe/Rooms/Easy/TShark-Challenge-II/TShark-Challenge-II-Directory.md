# TShark Challenge II: Directory

**Author:** Gresa Hisa  
**Platform:** TryHackMe  
**Category:** Network traffic analysis  
**Capture:** `directory-curiosity.pcap`

## Scenario

An alert reports that a user found a poorly protected file index and their curiosity led to problems. The task is to inspect the supplied PCAP with TShark, identify the suspicious domain and related HTTP activity, recover the transferred executable, then use VirusTotal to review its metadata and sandbox result.

All analysis below concerns the provided training capture.

## Tools

- TShark
- `sha256sum`
- VirusTotal

## 1. Locate the capture

The capture is in `~/Desktop/exercise-files`:

```bash
cd ~/Desktop/exercise-files
ls -l
```

Read a PCAP with TShark's `-r` option. A PCAP does not need to open in the file manager; TShark reads it from the terminal.

## 2. Review DNS queries and identify the suspicious domain

List the queried DNS names:

```bash
tshark -r directory-curiosity.pcap -Y dns -T fields -e dns.qry.name | sort -u
```

The results include ordinary Microsoft/Bing and certificate-checking domains, as well as `jx2-bavuong.com`. Checking the domains on VirusTotal identifies that domain as suspicious.

**Suspicious domain:** `jx2-bavuong[.]com`

The domain is defanged in this write-up by replacing the period with `[.]`.

## 3. Count HTTP requests to the suspicious domain

Filter for HTTP request packets whose Host header matches the domain, then count the matching lines:

```bash
tshark -r directory-curiosity.pcap \
  -Y 'http.request && http.host == "jx2-bavuong.com"' | wc -l
```

**Result:** 14 HTTP requests.

## 4. Find the domain's IP address

Extract the A-record answers from DNS traffic for the suspicious name:

```bash
tshark -r directory-curiosity.pcap \
  -Y 'dns.qry.name == "jx2-bavuong.com" && dns.a' \
  -T fields -e dns.a
```

**Result:** `141.164.41.174`  
**Defanged:** `141[.]164[.]41[.]174`

## 5. Read the server information

The HTTP response contains a `Server` header. One way to extract it is:

```bash
tshark -r directory-curiosity.pcap \
  -Y 'http.response && ip.src == 141.164.41.174' \
  -T fields -e http.server | sort -u
```

**Server info:** `Apache/2.2.11 (Win32) DAV/2 mod_ssl/2.2.11 OpenSSL/0.9.8i PHP/5.2.9`

This banner describes the server software reported in the captured HTTP response. A banner is useful evidence, but by itself it does not prove that every listed component or version is accurate.

## 6. Inspect the first TCP stream and directory listing

List TCP stream IDs associated with HTTP traffic to the suspicious domain:

```bash
tshark -r directory-curiosity.pcap \
  -Y 'http.host == "jx2-bavuong.com"' \
  -T fields -e tcp.stream | sort -nu
```

Follow stream `0` in ASCII, as requested by the exercise:

```bash
tshark -r directory-curiosity.pcap -q -z follow,tcp,ascii,0
```

The stream contains an HTTP request to the host and an HTTP response with a directory index. Inspect the HTML listing rather than the whole conversation; the response also contains page markup and references that are not file entries.

**Number of listed files:** 3  
**First filename:** `123[.]php`

## 7. Export HTTP objects

TShark can reconstruct files transferred over HTTP:

```bash
mkdir -p http-objects
tshark -r directory-curiosity.pcap \
  --export-objects http,http-objects -q
ls -lh http-objects
```

The export may contain several objects, including files with encoded or duplicate-looking names. The executable in the resulting list is `vlauto.exe`.

**Downloaded executable:** `vlauto[.]exe`

## 8. Calculate and look up the SHA256 hash

Calculate the hash of the exported executable:

```bash
sha256sum http-objects/vlauto.exe
```

**SHA256:**

```text
b4851333efaf399889456f78eac0fd532e9d8791b23a86a19402c1164aed20de
```

Search this SHA256 on VirusTotal. In the file report, review **Details / PE info** for the PEiD packer value and **Behavior / Lastline Sandbox** for the sandbox classification.

- **PEiD packer:** `.NET executable`
- **Lastline Sandbox:** `MALWARE TROJAN`

## Findings summary

| Item | Finding |
|---|---|
| Suspicious domain | `jx2-bavuong[.]com` |
| HTTP requests to domain | 14 |
| Resolved IP | `141[.]164[.]41[.]174` |
| HTTP server info | `Apache/2.2.11 (Win32) DAV/2 mod_ssl/2.2.11 OpenSSL/0.9.8i PHP/5.2.9` |
| Files in directory listing | 3 |
| First listed file | `123[.]php` |
| Downloaded executable | `vlauto[.]exe` |
| SHA256 | `b4851333efaf399889456f78eac0fd532e9d8791b23a86a19402c1164aed20de` |
| PEiD packer | `.NET executable` |
| Lastline Sandbox | `MALWARE TROJAN` |

## Key takeaways

- Use display filters to narrow a PCAP to relevant DNS, HTTP, or response traffic.
- DNS answers connect a queried name to an IP address; compare this evidence with HTTP Host headers and external reputation data.
- Following a TCP stream reveals the application-layer conversation, including HTTP headers and response bodies.
- Exporting HTTP objects makes it possible to hash transferred files and look them up by hash without relying on a filename alone.
- Treat server banners and sandbox verdicts as evidence from the capture or analysis service, and preserve their source when documenting findings.
