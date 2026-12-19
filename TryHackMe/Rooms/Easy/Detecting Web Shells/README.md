# Detecting Web Shells

[Easy rooms](../) · [TryHackMe room](https://tryhackme.com/room/detectingwebshells) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Was a PHP file requested, written or executed?**

## Evidence review

1. Locate the first quoted field in a raw Apache entry. Separate the HTTP method from the target. A URL containing the word PUT can otherwise count as a write.
2. Compare the PHP path with the virtual host mapping and file monitor record. Attribute execution only if the process event belongs to the worker handling this request.

**Completed · Easy · SOC analysis**  
[TryHackMe room](https://tryhackme.com/room/detectingwebshells) · [Easy rooms](../)

## Investigation question

Did someone place a server-side script on the web server, request it afterwards and cause the server to perform an unexpected action? Each part needs different evidence. A PHP filename in a log establishes only that a client requested a URL.

## Tasks 1–3 · How a web shell appears in telemetry

A web shell is a server-side script that accepts remote instructions over web requests. It can share the same web server, port and runtime as the legitimate application. That makes the sequence of events more useful than the extension alone.

| Stage | Evidence to look for | Limit |
| --- | --- | --- |
| File placement | A write event, new file hash or change outside a release window | A deployment can also create scripts |
| First access | A request to the new path after the write | A rewrite rule may serve another resource |
| Execution | A PHP worker spawning an unexpected process or initiating a connection | Some legitimate features invoke helper programs |
| Attribution | Request ID, application identity and trusted proxy logs | A shared IP can represent many users |

## Task 4 · Reading Apache access logs

These examples assume an offline copy of a standard Apache Common or Combined Log named `access.log`. Inspect the format first. Splitting on double quotes isolates the request line from the referrer and user agent.

```bash
head -n 2 access.log
awk -F'"' '{split($2,r," "); if (r[1]=="PUT") print $0}' access.log
```

For example, compare these three request lines from a synthetic log.

`PUT /media/a.php HTTP/1.1 → 201 · GET /help?topic=PUT HTTP/1.1 → 200 · PUT /media/a.php HTTP/1.1 → 204`

1. In the original log, locate the first quoted field. Split that field into method, target and protocol. This isolates the verb from any text in the URL.
2. Keep only rows whose first token equals PUT. Count those rows before grouping paths because a repeated write still counts as a request.
3. Group by target and order each group by timestamp. Compare the two responses with file modification records to distinguish reported creation from subsequent changes.

**How to verify** · Two PUT requests involve one distinct target. Three matches suggest a whole-line search. One match suggests you counted unique paths too early.

### Which PHP paths were requested?

```bash
awk -F'"' '{
  split($2,r," ")
  path=r[2]
  sub(/[?].*/, "", path)
  if (tolower(path) ~ /[.]php(\/|$)/) print path
}' access.log | sort | uniq -c | sort -nr
```

Removing the query string groups repeated requests to the same path. The original case is preserved because paths can be case-sensitive. The count represents requests per path, not files on disk. A rare PHP path inside a directory normally used for images deserves closer review.

### Why the two lists can differ

- A PUT request can target a URL with no PHP extension. An application can also handle uploads through POST.
- A 201 response indicates the server reported creation of a resource. It does not identify a physical file or establish execution.
- A 403 records refusal of that request. Check other timestamps before deciding whether the resource ever existed.
- A 200 can be a custom error page. Compare body type and length with the normal application response.

## Task 5 · Evidence beyond access logs

**Filesystem.** Work from a preserved copy. Map the request path through the virtual host, aliases and rewrite rules. Compare the resulting file with the deployed release, including owner, hash and modification time. Avoid opening suspicious scripts through the live web server.

**Host.** Review process creation events around the request. Record the parent process, child image, account and start time. A PHP worker launching an image converter during a thumbnail job may be expected. Compare its arguments and destination with ordinary jobs.

**Network.** For a supplied plaintext HTTP capture, use these Wireshark display filters separately.

```wireshark
http.request.method == "PUT"
http.request.uri contains ".php"
```

The second filter also matches query strings. Inspect the path before counting it. Select a request, follow its response frame and clear the request-only filter if the reply disappears. Encrypted traffic without decryption material requires another source such as reverse proxy logs.

## Task 6 · Worked investigation

**Practice scenario** · Synthetic records, separate from my room answers. All times below are UTC.

| Time | Source | Observation |
| --- | --- | --- |
| 09:14:02 | Access log | PUT /media/report.php returned 201 |
| 09:14:03 | File monitor | A new report.php appeared under the mapped media directory |
| 09:14:11 | Access log | POST to the same path returned 200 |
| 09:14:12 | Endpoint log | A PHP worker started an unexpected command interpreter |

**Assessment.** The matching write and subsequent request make the path a strong candidate for investigation. The process event adds evidence of execution, but another concurrent request could have triggered it. Check clock offsets before relying on the one-second difference.

**How to verify** · Match the application request ID to the worker PID and process start time. Compare the file hash with the release manifest and inspect a copy as text. If worker attribution is unavailable, report the process event as correlated by time only.

## Task 7 · Response and prevention

Preserve the file, relevant logs and process evidence before removal. Restrict access to the affected service, determine how the write occurred and assess other files changed in the same period. Restore from a trusted build and verify the original write path has been corrected.

Keep uploads outside executable web directories, give the web account only the write permissions it needs and alert on new scripts in writable locations. Validate the fix using an inert test file and confirm ordinary uploads still work.

## Assessment

> **Potential impact** · A writable directory handled by a script runtime can turn stored files into executable content.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Separate uploads from application code and restrict the worker’s filesystem permissions. |

## Retest

Upload an inert fixture in staging. Confirm that it is served as data, ordinary images still render and the write appears in the file audit log.

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
