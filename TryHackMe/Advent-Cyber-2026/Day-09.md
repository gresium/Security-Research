# Day 09 — Next Door Neighbour

**Room:** Insecure Direct Object References (IDOR)  
**Status:** Completed  
**Author:** Gresa Hisa

---

## Objective

I tested whether the Gazette subscriber portal checked that the logged-in user was allowed to view the account requested in the URL.

## Investigation notes

After signing in to the training account, I looked at the account URL and found a numeric `user_id` parameter. The page used that value to decide which subscriber record to show. Changing the number loaded a different account, which demonstrated the IDOR: the application accepted a direct object reference without checking authorization for that specific record.

That distinction matters:

- **Authentication** answers who has signed in.
- **Authorization** checks whether that user can access the requested object.

The portal performed the first check but failed the second. Encoding the ID with Base64 would only disguise it; it would not add access control. Replacing sequential IDs with random values can make guessing harder, but the server still has to verify permission on every request.

## What I took away

Authorization must be enforced on the server for every object request. A user should only receive records they are entitled to see, regardless of whether an identifier is sequential, encoded, or hard to guess.

---

<p align="center">Author<br><b>Gresa Hisa</b></p>
