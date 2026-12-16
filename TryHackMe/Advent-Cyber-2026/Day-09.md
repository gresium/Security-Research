# Day 09 — Next Door Neighbour

- **Status:** Completed
- **Focus:** IDOR and access control

## Lab notes

Examined how changing an object reference can expose another user's data when authorization checks are missing.

## Key takeaway

Applications must verify access rights for each requested object, not trust a supplied identifier.
