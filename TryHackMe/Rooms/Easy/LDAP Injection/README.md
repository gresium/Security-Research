# LDAP Injection

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does a legitimate surname break directory lookup?**

## Evidence review

1. Identify whether the value becomes a search filter value or part of a distinguished name. The two LDAP syntaxes have different rules for literal characters.
2. Review the application’s chosen directory library and corresponding unit fixtures. Check that literal punctuation is preserved in the user-visible record while the directory API receives correctly handled values.

## LDAP filter value or directory name?

> **Illustrative evidence** · An employee surname contains parentheses and a directory search fails.

1. Locate the directory API call in the supplied code. Determine whether the surname forms a search value or part of a distinguished name.
2. Check which library routine handles that context. Filter values and directory names follow different escaping rules.
3. Use the application’s unit tests with an ordinary surname and one containing parentheses. Compare the resulting record IDs with the fixture directory.

**Interpretation** — The intended literal name should resolve without a parse error. An empty result also warrants checking spelling, search base and test data.

## Assessment

> **Potential impact** · A name may cause a failed lookup or an unintended selection when application data is interpreted as directory syntax.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use context-appropriate directory APIs with correctly typed values and minimal directory access. |

## Retest

Compare ordinary, accented and parenthesised surnames in a fixture directory. Each should return only the intended record.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room summary

This completed room moves from LDAP directory structure and search filters to injection fundamentals, exploitation, blind inference, and automation. The target is a deliberately vulnerable web application backed by LDAP.

## Tools and concepts

- Room AttackBox or VPN-connected Linux VM
- Browser and developer tools
- Burp Suite Repeater (or an equivalent HTTP client)
- LDAP distinguished names (DNs), attributes, and search filters
- A small script for the final automation task

## Walkthrough

### 1. Start both lab environments

Launch the attacker environment and target VM. Record the generated target address and use only that address for requests. Confirm the web service is reachable before interpreting an application error as an LDAP result.

### 2. Understand the directory model

Review the directory tree, entries, attributes, and distinguished names. A DN identifies an entry in the tree; a search filter selects entries based on attribute conditions. Keep this structure in view when predicting how an application query will behave.

### 3. Learn the application's search behavior

Use the normal web form first. Intercept a request in Burp, send it to Repeater, and record the baseline response for a known-good input and a non-matching input. Note which parameter is user-controlled and whether the response reveals result counts, errors, or login state.

### 4. Test injection in a controlled way

Change one input at a time using LDAP metacharacters and filter logic from the room. Compare the response with the baseline. A successful test changes the filter's meaning or returned entries; simply receiving a different error is not enough to establish exploitable behavior.

### 5. Work through blind LDAP injection

When the application does not reveal directory data directly, use observable differences—such as response content, status, or timing—as a true/false signal. Form one question at a time about the directory data and keep a record of which response means true. Avoid launching a large automated run before confirming the signal manually.

### 6. Automate only after validating the method

Build a bounded script that sends the tested request, checks the known response condition, and iterates over a limited character set or candidate list. Include delays and stop conditions appropriate for the lab. Compare the script’s output against the manual observations.

## Root cause and prevention

Injection occurs when untrusted input changes the structure of a directory filter. Use safe LDAP APIs and filter escaping, validate expected data types, avoid constructing filters through string concatenation, and ensure the application account has only the directory permissions it requires.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
