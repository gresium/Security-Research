# Neighbour | TryHackMe

| | |
|---|---|
| **Platform** | TryHackMe |
| **Room** | [Neighbour](https://tryhackme.com/room/neighbour) |
| **Difficulty** | Easy |
| **Category** | Web, Broken Access Control |
| **Vulnerability** | IDOR (Insecure Direct Object Reference) |
| **Tools** | Firefox on the THM AttackBox |
| **Target** | `10.82.139.174` |
| **Date** | 27 December 2026 |

## Summary

The login page leaks working guest credentials in an HTML comment. After logging in as guest, the profile page picks the account to display from the `user` parameter in the URL. The server never checks whether that account belongs to the logged-in user, so changing the value to `admin` opens the admin profile and reveals the flag.

**Attack chain:** view source → guest login → change `user` parameter → admin profile → flag

## Walkthrough

### 1. Open the target

I opened the machine IP in the browser and got a login page:

```
http://10.82.139.174/
```

### 2. First IDOR attempt, without a login

I tried IDOR straight away, before logging in. It did not work, so I needed a valid session first.

### 3. View the page source

The login page hints at `Ctrl+U`. The source contains a developer comment with credentials:

```html
<!-- use guest:guest credentials until registration is fixed. "admin" user account is off limits! -->
```

This gives away two things:

- a working login: `guest:guest`
- a valid privileged username: `admin`

![Guest credentials in the page source](images/01-source-guest-credentials.png)

### 4. Log in as guest

I logged in with `guest` as username and password. The profile page takes the username from the URL:

```
http://10.82.139.174/profile.php?user=guest
```

### 5. Exploit the IDOR

I changed the parameter from `guest` to `admin`:

```
http://10.82.139.174/profile.php?user=admin
```

The server returned the admin profile while I was still logged in as guest. No admin password was needed.

![Admin profile with the flag](images/02-admin-flag.png)

### Flag

```
flag{66be95c478473d91a5358f2440c7af1f}
```

## Findings

| # | Finding | Reference | Impact |
|---|---|---|---|
| 1 | IDOR in `profile.php` through the `user` parameter | CWE-639, OWASP A01 Broken Access Control | Any logged-in user can open other users' profiles, including admin |
| 2 | Credentials in an HTML comment | CWE-615 | Any visitor can get a valid session |

**Root cause:** the application checks that a user is logged in (authentication), but not whether that user may view the requested profile (authorization).

## Remediation

1. Take the user from the server-side session, not from the URL:

   ```php
   // Vulnerable
   $user = $_GET['user'];

   // Fixed
   $user = $_SESSION['username'];
   ```

   *Illustrative code, the room's real source was not visible.*

2. If a parameter is needed, check on every request that the logged-in user may access that object, and return `403` if not.
3. Remove credentials and internal notes from HTML comments before deployment.
4. Disable the shared guest account, or give it a strong password and minimal rights.

Random IDs instead of usernames make guessing harder, but they do not replace the authorization check.

## Lessons Learned

- Read the page source early, comments can leak credentials and usernames.
- If IDOR fails without a login, get a low-privileged session and test again.
- Any URL parameter that names a user or object is worth testing.

---

<div align="center">

**Author | Gresa Hisa**

</div>
