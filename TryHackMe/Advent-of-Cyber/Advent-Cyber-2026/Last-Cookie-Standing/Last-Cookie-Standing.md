# Day 12 — Last Cookie Standing

**Room:** Race conditions  
**Status:** Completed

---

## Objective

I tested whether the incident portal could issue duplicate investigation tokens when several requests tried to update the same report close together.

## 1. Understand the normal operation

The portal was supposed to check a report's token state and then update it. If the check and update happen as separate operations, two requests can both read the same old state before either one saves its change.

That short interval between reading and updating shared state is where the race can happen.

## 2. Run the room's concurrent test

I ran the supplied script:

```bash
python3 race_test.py
```

The script sent the requests close together. I compared the returned statuses and token values, then checked the portal's token history. The room's result showed duplicate tokens for the same report, demonstrating that the operation had not been handled as one indivisible update.

## 3. Compare with sequential behaviour

A sequential request gives the application time to record one update before the next request checks the state. Concurrent requests can overlap, so both may pass a check based on the same stale value. The issue is not that either request is malformed; it is that the shared state changes at the wrong time relative to the checks.

## What I learned

A race condition depends on timing and shared state. Critical operations should use an atomic database transaction, locking, or another server-side mechanism that prevents two requests from both acting on stale state.

---

<div align="center">

**Author | Gresa Hisa**

</div>
