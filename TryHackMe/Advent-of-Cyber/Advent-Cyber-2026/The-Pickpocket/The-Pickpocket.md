# Day 14 — The Pickpocket

**Room:** Malware awareness and information stealers  
**Status:** Completed

---

## Objective

I used the room's safe stand-in tool to compare what an information stealer could read from a browser profile with what it could retrieve from a separate, locked password-manager vault.

## 1. Inspect browser-saved credentials

The room placed the recovered training tool in `~/recovered-tool`. I entered that directory and ran it against its default browser-password target:

```bash
cd ~/recovered-tool
./peek-passwords.sh
```

The script displayed the made-up credentials saved in the practice browser profile. This showed why browser-saved credentials can be attractive to malware running in the user's session: the browser must be able to access them for autofill.

## 2. Try the separate vault

I pointed the same tool at the password-manager vault:

```bash
./peek-passwords.sh --target vault
```

The tool did not retrieve the locked vault's contents. That result was different from the browser-profile test: the vault required its own protection rather than being available through the browser's saved-password store.

## 3. Connect the result to prevention

An information stealer can arrive through a fake download, cracked software, a malicious attachment, or a link. A password manager does not make a device immune to malware, but a separately protected vault can prevent the simple browser-profile grab shown in the exercise.

## What I learned

Using unique passwords, MFA, careful download habits, and a password manager together reduces the chance that one stolen credential compromises several accounts. The lab tool was a safe demonstration against practice data; I did not use it against real credentials.

---

<div align="center">

**Author | Gresa Hisa**

</div>
