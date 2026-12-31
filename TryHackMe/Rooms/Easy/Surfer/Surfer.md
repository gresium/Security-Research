# Surfer

| | |
|---|---|
| **Platform** | TryHackMe |
| **Room** | [Surfer](https://tryhackme.com/room/surfer) |
| **Difficulty** | Easy |
| **Category** | Web, SSRF |
| **Target** | `10.82.145.55` (24X7 System+) |
| **Tools** | Firefox, Developer Tools |
| **Status** | Completed, 31.12.2026 |

---

## How I cracked it, in short

1. `robots.txt` showed me a hidden chat file.
2. The chat gave away the admin's password.
3. Logged in as admin, I found a page with the flag, but it only opens for the server itself.
4. The **Export to PDF** button makes the server open a page and put it into a PDF.
5. I changed which page it opens to the one with the flag.
6. The server opened it for me, and the flag was in the PDF.

**The trick:** I was not allowed to open the page, but the server was. So I made the server open it for me. This is called **SSRF** (Server-Side Request Forgery).

---

## Step by step

### Step 1: Find something hidden

The website only showed a login page, and I had no account. So I checked `robots.txt`, a file that tells search engines which paths to skip:

```
http://10.82.145.55/robots.txt
```

```
User-Agent: *
Disallow: /backup/chat.txt
```

**Found:** a chat backup that is not linked anywhere on the login page, but that anyone can open.

### Step 2: Get the password from the chat

I opened `http://10.82.145.55/backup/chat.txt`. It is a conversation between **Admin** and Kate. This line gave me the login:

> Kate: Also Don't forget to change the creds, plz stop using your username as password.

His username and password are the same word, and in the chat he is called Admin. So I tried:

| Username | Password |
|---|---|
| `admin` | `admin` |

**It worked, I was in.**

The chat also told me what to look for next:
- There is a new **export2pdf** tool.
- There is an **internal server** that serves the **flag**.

### Step 3: Find the page with the flag

The **Recent Activity** box on the dashboard names the internal page. I opened it in my browser:

```
http://10.82.145.55/internal/admin.php
```

```
This page can only be accessed locally.
```

**Found:** the right page, but it is locked. "Locally" means it only answers if the request comes from the server itself. Mine came from my own machine.

**So I needed a way to make the server open this page for me.**

### Step 4: Find a way to use the server

The PDF tool from the chat was the obvious candidate. I clicked **Export to PDF** once without changing anything, and the PDF started like this:

```
Report generated for http://127.0.0.1/server-info.php
```

`127.0.0.1` means "this computer". So the **server** opened a page on itself and put it into the PDF. That is exactly what I needed, only with a different page.

The address is stored in a hidden field of the form, called `url`. Hidden only means that it is not visible on the page. I can still change it in my browser, and the server does not check it.

**Found:** the weak spot. I decide which page the server opens.

### Step 5: Swap the page and get the flag

On the dashboard, I pressed F12, opened the **Console** and replaced the address in the hidden field:

```js
document.querySelector('[name="url"]').value = "http://127.0.0.1/internal/admin.php"
```

| | Page that the server opens |
|---|---|
| **Before** | `http://127.0.0.1/server-info.php` |
| **After** | `http://127.0.0.1/internal/admin.php` |

Then I sent the form with **Export to PDF**, without reloading the page, because a reload resets the field. The new PDF:

```
Report generated for http://127.0.0.1/internal/admin.php
flag{6255c55660e292cf0116c053c9937810}
```

**Cracked.**

### Why the server let me through

```
Me      ->  internal page                refused, the request comes from outside
Me      ->  PDF tool  ->  internal page  allowed, the request comes from the server
```

The internal page only checks **who** is asking. It saw the server asking and answered. It could not know that I had told the server to ask.

---

## What did not work first

| What I tried | What happened | Why |
|---|---|---|
| Opened `127.0.0.1/internal/admin.php` in my browser | Unable to connect | In my browser, `127.0.0.1` is my own machine, not the target |
| Opened `172.17.0.2/internal/admin.php` in my browser | 404 Not Found | A private Docker address that does not lead to the target from my machine |
| Sent the form with `curl` | Empty PDF | The request did not include my login session |
| Ran the console command on the wrong tab | `querySelector(...) is null` | The form is only on the dashboard |

The first two failed for the same reason: the address bar always sends the request from **my** machine. The address had to go into the PDF form, because the **server** reads that one.

---

## Flag

```
flag{6255c55660e292cf0116c053c9937810}
```

---

## Findings and fixes

| Finding | Severity | Fix |
|---|---|---|
| **SSRF in `export2pdf.php`** (CWE-918) | High | Do not accept a URL from the user. Let the server choose from a fixed list of reports |
| **Weak admin password**, same as the username (CWE-521) | High | Use a strong, unique password and add MFA |
| **Chat backup is public** (CWE-552) | Medium | Remove it from the web folder. `robots.txt` does not protect a file |
| **Internal page trusts the source IP** (CWE-291) | Medium | Require a login on internal pages too |

If the tool really has to load URLs, allow only known destinations, check the IP address after DNS resolution, and do not follow redirects without checking them again.

The severity ratings are my own assessment.

---

## Lessons learned

- `robots.txt` hides nothing. It can show where to look.
- A refused page is still useful, because it confirms that the path exists.
- Hidden form fields can be changed by the user.
- With SSRF, always ask **who** sends the request.
- `127.0.0.1` means a different machine depending on who opens it.

---

## References

- [OWASP: Server-Side Request Forgery](https://owasp.org/www-community/attacks/Server_Side_Request_Forgery)
- [CWE-918: Server-Side Request Forgery](https://cwe.mitre.org/data/definitions/918.html)

---

<p align="center">Author | Gresa Hisa</p>
