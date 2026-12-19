# Protocols and Servers 2

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How much can an observer still see after transport encryption?**

## Evidence review

1. In the supplied captures align sessions at connection establishment. Compare roles, direction and elapsed time. Absolute timestamps differ between sessions.
2. Inspect decoded protocol fields before and after encryption begins. Record which application information is readable and which metadata remains visible. Check whether the analyst environment has supplied decryption material.

## What remains visible after encryption?

> **Illustrative evidence** · Two lab captures show similar sessions. One exposes commands and the other shows encrypted records.

1. Align the two captures at connection establishment. Use relative time and endpoint roles because absolute timestamps differ between sessions.
2. Compare the first application exchange. Note which protocol fields Wireshark can parse and redact any personal content before recording observations.
3. In the encrypted session separate handshake metadata from application data. Record packet lengths and direction without inferring the exact request from them.

**Interpretation** — Encrypted records can still reveal timing and endpoints. If readable application data appears, check whether the capture environment supplied decryption keys.

## Assessment

> **Potential impact** · Plaintext transport can expose private content while encrypted traffic can still reveal communication timing and endpoints.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use authenticated encryption for sensitive traffic and disable unnecessary plaintext fallback. |

## Retest

Review the protected fixture without decryption keys. Confirm application content is unavailable to a passive observer while the authorised client still functions.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room demonstrates the risks of cleartext protocols, packet sniffing, man-in-the-middle positioning, and password attacks, then compares them with TLS and SSH protections.

## Environment and tools
Use the room's AttackBox, attached lab, supplied traffic, Wireshark/tcpdump, and SSH client. Confirm the target address and service from the room before connecting.

## Walkthrough

### 1. Inspect the supplied traffic
Open the capture in Wireshark, filter for the task's protocol, and use **Follow TCP Stream** to reconstruct the exchange. Identify what is visible in the cleartext stream, including the exact credential or data requested.

### 2. Understand interception
In the room's MITM scenario, follow the provided network layout and task instructions. Identify which device is between client and server, what traffic it can observe or alter, and why a client that fails to authenticate the server may accept an impersonator.

### 3. Compare TLS-protected traffic
Inspect the TLS handshake and certificate details in the room example. Once the session is encrypted, application data should not be readable in the packet payload without session secrets. Verify hostname/issuer/validity rather than treating any certificate as trusted.

### 4. Use SSH for secure remote access
Connect only to the room endpoint with the supplied credentials. Note host-key verification and the encrypted channel; SSH protects the session but does not make weak passwords or compromised endpoints safe.

### 5. Complete the password-testing task
Use only the lab service and the supplied wordlist or candidate material. Capture the task's evidence, validate the result once through the intended client, and stop.

## Security takeaways
Replace plaintext services, enforce TLS with proper certificate validation, use SSH for administration, and protect credentials with MFA and rate controls. Encryption prevents passive reading; authentication and endpoint security remain necessary.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
