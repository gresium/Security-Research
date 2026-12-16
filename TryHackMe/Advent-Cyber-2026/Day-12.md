# Day 12 — Last Cookie Standing

**Room:** Race conditions  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I tested whether the incident portal could issue more investigation tokens than its rule allowed when several requests arrived at nearly the same time.

## Method

I compared a normal, sequential request with a group of concurrent requests. The portal was supposed to check the report's token state and then update it. If those steps are separate, multiple requests may all read the same old state before any request records its update.

The room's supplied test script sent requests concurrently:

```bash
python3 race_test.py
```

I compared the returned statuses and token values, then checked the portal's token history. Duplicate tokens for the same report showed that the check and update had not been handled atomically.

## What I took away

Race conditions depend on timing and shared state. A result can be inconsistent even when each individual request looks valid. Critical operations need to be atomic or protected by synchronization and server-side state checks.

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
