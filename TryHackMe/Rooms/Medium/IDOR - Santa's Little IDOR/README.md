# IDOR — Santa’s Little IDOR

**Difficulty:** Medium
**Platform:** TryHackMe Advent of Cyber 2025
**Official room:** IDOR — Santa’s Little IDOR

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

## One ownership rule across four ID formats

**Practice scenario** · A parent account can see its own child record and a voucher assigned to that child.

1. Draw the account, child and voucher as three separate records. Connect each voucher to its child and each child to the authorised parent. The ID format changes how a record is located, not who owns it.
2. Create a matrix with owning parent, unrelated parent and anonymous visitor as rows. Give viewing and redeeming separate columns because a voucher can already be spent.
3. Compare the application’s recorded authorisation decisions with each cell. Look for the authenticated parent ID, the resolved child relationship and voucher state.

**How to verify** · An owning parent may see a spent voucher without being allowed to redeem it again. A role check on its own cannot capture that distinction.

[Back to Medium rooms](../README.md)
