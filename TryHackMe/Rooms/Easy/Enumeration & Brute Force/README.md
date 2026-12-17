# Enumeration & Brute Force

## Room objective
This completed room explores account enumeration and password-guessing risks in login workflows. It shows how inconsistent responses can reveal valid usernames and why weak rate controls make password attacks more practical.

## Tools
Browser and Burp Suite Repeater/Intruder in the room environment; a small, approved candidate list supplied by the task.

## Walkthrough
1. **Establish a baseline** with a known invalid username/password and record status, response text, length, and timing.
2. **Compare authentication responses** for the room's test usernames. Look for differences that reveal whether an account exists, but repeat carefully to exclude transient errors.
3. **Identify the rate controls.** Observe lockout, throttling, CAPTCHA, MFA, and response delay behavior described in the task.
4. **Run a bounded test** only with the room's approved accounts and wordlist. Configure Intruder positions and payload limits, then monitor results and stop when the exercise condition is met.
5. **Separate username and password signals.** A valid username response is not a successful login; confirm authentication with the session state and protected resource.
6. **Document the risk and controls.** Recommend uniform error messages, rate limiting, MFA, breached-password checks, and monitoring for distributed attempts.

## Scope
Never use credential-guessing against accounts or services outside the lab. Keep attempts low-volume and preserve the exact request and evidence.

## Compare authentication signals
Capture a baseline failed login and compare response text, length, status, and timing for the room's candidate usernames. A single difference can be noise, so repeat a small controlled sample. Configure Intruder only with the room-provided list and stop after the task's condition. Confirm any valid account through a normal login and check session state. Use uniform errors, rate limits, MFA, and monitoring to reduce enumeration and guessing risk.

## Interpreting repeated login failures

**Practice scenario** · One account records 40 failures from a single corporate address.

1. Group the failures by account, device and minute. Keep a separate row for unknown devices because a shared address can represent many users.
2. Calculate the time gaps between successive events. Fixed intervals often point to an automated retry, though they do not establish intent.
3. Compare the first failure with password changes and scheduled service starts. Check whether a successful sign-in came from the same device.

**How to verify** · A recurring client error after a password change supports stale configuration. Escalate unexplained successful access separately.

[Back to Easy rooms](../README.md)
