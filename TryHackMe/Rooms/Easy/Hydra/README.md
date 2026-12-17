# Hydra

## Room objective
This completed room introduces Hydra for testing login strength against services in an authorized lab. It demonstrates how weak credentials and insufficient rate controls can be abused and how to scope password testing safely.

## Tools and preparation
Hydra, the room's target service, and the supplied username/password lists. Confirm the correct protocol and login form before running any attempt.

## Workflow
1. **Enumerate the service.** Identify the target host, port, protocol, and authentication endpoint from the room. Confirm reachability with a single connection test.
2. **Inspect the login behavior.** Determine required fields, failure text, and whether the service uses cookies or CSRF tokens. For web forms, the request syntax must reflect the actual form.
3. **Select a narrow test set.** Use only the provided accounts and wordlist. Avoid large lists or high concurrency that could lock accounts or overload the lab.
4. **Configure Hydra accurately.** Specify target, service, username/password source, and failure condition. Verify options before starting; incorrect failure text can make every attempt appear successful.
5. **Validate a result manually.** Test a recovered credential once through the normal login page and confirm the resulting account. Do not treat tool output alone as proof.
6. **Explain defenses.** Recommend MFA, rate limiting, progressive delays, account lockout designed to resist denial-of-service, breached-password screening, and monitoring.

## Scope
Credential testing is permitted only against the assigned room service. Do not reuse the technique against real accounts or external systems.

## Controlled login testing
First confirm the room service, port, login fields, and failure message with one manual request. Select a tiny supplied wordlist and configure Hydra's module and failure condition accurately; a wrong failure string can mislabel every response. Keep concurrency low to avoid lockouts or VM instability. Validate one reported credential through the normal login interface and record the account context. Defenses include MFA, throttling, monitoring, and breached-password checks; account lockout alone can be abused for denial of service.

## Distinguishing failed logins from tool attribution

**Practice scenario** · An authentication log shows rapid failures and a lockout.

Several clients can generate that pattern. A lockout establishes a policy response while the software responsible remains unknown.

**How to verify** · Compare service logs with authorised exercise times and endpoint process records. Avoid naming a tool without corroboration.

[Back to Easy rooms](../README.md)
