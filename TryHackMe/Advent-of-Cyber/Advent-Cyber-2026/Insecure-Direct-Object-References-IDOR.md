# Day 09 — Next Door Neighbour

**Room:** Insecure Direct Object References (IDOR)  
**Status:** Completed

---

## Objective

I checked whether the Gazette subscriber portal enforced authorization for each account record, or whether changing an identifier in the URL let me read another subscriber's data.

## 1. Start with the account I was allowed to use

I signed in using the training account provided by the room and opened its subscriber page. I looked at the URL and noticed a numeric `user_id` value. That value was a direct reference to the record the page requested.

## 2. Change the object reference in the lab

I changed the numeric `user_id` in the URL and loaded the page again. The portal returned a different subscriber record even though I remained signed in as the same training user. That showed the server was using the supplied identifier without checking that this user was allowed to access that particular record.

I stayed within the room's supplied portal. The result came from the response showing another record, not just from the fact that the number was easy to change.

## 3. Identify the missing control

Authentication answers “who is signed in?” Authorization answers “is this signed-in user allowed to see this record?” The portal had an authenticated session, but it did not correctly enforce the second check for the requested object.

Encoding an identifier would only disguise it. Random IDs may make guessing less convenient, but the server must still check permission on every request.

## What I learned

An IDOR is an authorization failure. The server needs to verify access to the specific object requested, regardless of whether its identifier is sequential, encoded, or difficult to guess.

---

<div align="center">

**Author / Gresa Hisa**

</div>
