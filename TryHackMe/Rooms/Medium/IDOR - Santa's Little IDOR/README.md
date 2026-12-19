# IDOR — Santa’s Little IDOR

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which parent is authorised to use the voucher?**

## Evidence review

1. Draw three records from the seasonal exercise, the parent account, the child and the voucher. Mark the owner relationship separately from how each identifier is represented. Encoding or hashing changes appearance without establishing entitlement.
2. Read the server decision for viewing a child record separately from redeeming a voucher. A parent might retain permission to view an already spent voucher. Document both ownership and current redemption state.

## One ownership rule across four ID formats

> **Illustrative evidence** · A parent account can see its own child record and a voucher assigned to that child.

1. Draw the account, child and voucher as three separate records. Connect each voucher to its child and each child to the authorised parent. The ID format changes how a record is located, not who owns it.
2. Create a matrix with owning parent, unrelated parent and anonymous visitor as rows. Give viewing and redeeming separate columns because a voucher can already be spent.
3. Compare the application’s recorded authorisation decisions with each cell. Look for the authenticated parent ID, the resolved child relationship and voucher state.

**Interpretation** — An owning parent may see a spent voucher without being allowed to redeem it again. A role check on its own cannot capture that distinction.

## Assessment

> **Potential impact** · Checking only the authenticated role can expose another family’s records or approve a reward outside the intended account.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Resolve object ownership on the server and check both the parent relationship and voucher state before committing redemption. |

## Retest

Use owning parent, unrelated parent and anonymous fixtures against valid and spent vouchers. Only an eligible owner may redeem an unused voucher once.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Overview

This room demonstrates that an identifier’s format does not enforce authorization. The practical sequence examines an account ID, Base64-encoded child IDs, hash-like identifiers, and predictable time-based voucher IDs. A separate optional challenge uses Burp Intruder for controlled enumeration.

## Tools and lab setup

- Browser Developer Tools, especially **Network** and **Storage**.
- Burp Suite / Intruder for the optional enumeration challenge.
- A Base64 decoder, hash identifier, or UUIDv1 decoder for understanding encoded identifiers.
- Room target: start the machine and use the supplied lab credentials shown on TryHackMe.

## Workflow

### 1. Establish the authorization model

Distinguish authentication (which account made the request) from authorization (whether that account may access the requested object). Record the object ID and the logged-in user before testing.

### 2. Numeric account reference

In the room web app, inspect browser Developer Tools → **Network**, reload the dashboard, and inspect the `view_accountinfo` request and response. The official walkthrough describes the test account’s `user_id` as `10`. Change the value in the room’s local-storage `auth_user` entry to `11`, reload, and compare the returned account data. Restore the original value after the demonstration.

### 3. Encoded child reference

Open the first child profile and inspect the corresponding Network request. The room demonstrates that a value such as `Mg==` is Base64 for the numeric identifier `2`. Decode the observed value, change only the object identifier in the lab request, and check whether the server enforces ownership.

### 4. Hash-like reference

Inspect the child-edit request and determine whether the opaque value is derived from a predictable input. Identify the encoding/hash using the room’s tools, then verify the derivation against a known room object before testing another one. Encoding or hashing an identifier does not replace a server-side permission check.

### 5. Predictable voucher reference

Inspect the voucher format. The room explains how UUID version 1 incorporates time-related information, which can make a voucher guessable when the generation window is known. Use the date/time window and endpoint in the task only; do not enumerate outside the lab.

### 6. Optional enumeration

The official bonus recommends Burp Intruder for iterating candidate values against the provided endpoint. Send the room request to Intruder, mark only the identifier, use the task’s bounded candidate set, and compare response status, size, and content. Confirm any candidate manually.

## What to record

For each test, note the authenticated identity, endpoint, object identifier before and after, response difference, and whether unauthorized data or an action was exposed. The remediation is an authorization check on every object access, based on the authenticated user and object ownership; random IDs alone are not a fix.

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
