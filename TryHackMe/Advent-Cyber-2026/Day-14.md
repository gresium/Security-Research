# Day 14 — The Pickpocket

**Room:** Malware awareness and information stealers  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I learned how an information stealer gets browser-saved passwords and tested the difference between browser storage and a separate password-manager vault.

## Lab notes

An info stealer is malware designed to quietly collect information. It commonly reaches a victim through fake downloads, cracked software, attachments, or malicious links. The room explained why browser-saved passwords are attractive: the browser needs access to the decryption key to autofill them, and malware running as the user may be able to use that same access.

The lab's safe stand-in could be run from its recovered-tool directory:

```bash
cd ~/recovered-tool
./peek-passwords.sh
```

It displayed the made-up credentials saved in the practice browser profile. I then tested the password-manager vault:

```bash
./peek-passwords.sh --target vault
```

The tool could not retrieve the locked vault's contents.

## What I took away

A password manager, unique passwords, MFA, and careful downloading work together. The vault test returned **nothing** because the separate vault stayed protected. No single habit solves every malware risk, but this blocks the quick browser-password grab shown in the lab.

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
