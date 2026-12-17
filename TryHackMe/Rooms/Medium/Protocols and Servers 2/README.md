# Protocols and Servers 2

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

## Practical analysis workflow

Start by identifying the lab interface, target address, and whether the task uses live traffic or a supplied capture. Establish a normal baseline first. Then vary one factor at a time—destination, protocol, port, flag, or filter—and compare the resulting packets or command output. Preserve the exact command and relevant output so the finding can be repeated.

When a result is unexpected, check name resolution, routing, interface selection, local firewall behavior, and whether the target is reachable before changing scan options. Explain what the evidence proves and what it does not prove: a filtered port does not establish that a service is absent, and a single response is not a complete inventory.
