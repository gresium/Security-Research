# Water Bottle

**Difficulty:** Easy
**Platform:** TryHackMe
**Official room:** Water Bottle

## Room objective

This is a one-question OSINT investigation. The author remembers using a water-refilling station until 2014, but not its name or phone number. A new water-refilling business now occupies its former location near Boni Avenue. The original station's contact number is 12 digits and begins with `63922`.

The requested flag format is `THM{lowercase_stationname_12digitnumber}`.

## Tools

- **Google or another search engine:** search public business listings, indexed pages, and local references.
- **Maps and street imagery:** narrow the search to the part of Boni Avenue described by the room and compare present-day businesses with the former location.
- **Public directories/social pages:** corroborate a candidate's historic name and phone number.
- **Research notes:** preserve URLs and distinguish confirmed details from guesses.

## Investigation workflow

1. Extract the two independent clues from the room: the **location** (near Boni Avenue, at the site of a newer refill station) and the **partial phone number** (`63922...`).
2. Use map search and street imagery to identify the present-day water-refilling business at plausible locations along Boni Avenue. Do not assume that the current business is the answer; it is a geographic pivot to the former site.
3. Search the current business name and address alongside terms such as “water refilling station,” “formerly,” and the older time clue (used until 2014). Check public directories and archived/indexed pages for previous occupants.
4. For each candidate former station, search the name together with the `63922` prefix. Philippine mobile numbers may appear in different formatting, so compare the digits after normalizing spaces, punctuation, and any leading international prefix.
5. Cross-check both required fields independently: the station must match the location history, and its number must be 12 digits beginning `63922`. Do not submit a number merely because its prefix matches.
6. Format the result exactly as `THM{stationname_number}`, with the station name lowercase and the number unbroken. Keep the public source links that support the name and number.

## Scope and reliability

This task is public-source research, not a technical attack. Do not call or message unrelated numbers. A map pin alone does not prove a historical tenant; corroborate the business identity and contact number.

## Which business occupied the address in 2014?

**Practice scenario** · Two water stations share a street address across different years.

A current listing supports the present occupant. A dated photo or directory entry can establish the earlier trading name.

**How to verify** · Make a timeline of sign text, storefront landmarks and source date. Require an independent historical match for the number before normalising its digits.

[Back to Easy rooms](../README.md)
