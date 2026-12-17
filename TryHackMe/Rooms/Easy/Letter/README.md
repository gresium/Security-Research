# Letter

**Difficulty:** Easy
**Platform:** TryHackMe
**Official room:** Letter

## Room objective

This is a historical OSINT challenge based on three files in a ZIP archive: a damaged envelope, a torn newspaper clipping, and a handwritten French note. Use the clues to find the delivery-address postal code, then identify the full name and age of the person described in the note.

Flag format: `THM{Name_Surname_age}`, with only the first letter of the name and surname capitalized.

## Tools

- **Archive utility:** list and extract the supplied ZIP.
- **Image viewer / zoom:** inspect the envelope and clipped newspaper at full resolution.
- **French-to-English translation:** understand the note and article fragments; retain the French original for searching.
- **Search engine and newspaper/history archives:** cross-reference dates, names, locations, and the historical event.
- **Postal-code reference:** verify the address location once identified.

## Investigation workflow

1. List and extract the room archive. Keep the original files unchanged; identify the envelope image, newspaper clipping, and note.
2. Inspect the envelope image at high zoom. Transcribe the visible recipient, organization, postal marks, and address fragments. The first task asks for the delivery postal code; verify it against the inferred French location instead of trusting water-damaged handwriting alone.
3. Read and translate the handwritten note. Extract relationships and constraints about the person (for example, family relationship, age, and what happened “that day”).
4. Examine the newspaper clipping. Translate the readable headlines and use dates/names in secondary headlines to establish the publication period. Search distinctive French phrases and the event description, not only broad English terms.
5. Match the torn article's location, date, and event details to an independent historical source. Use the event to identify the person the note refers to.
6. Verify the person's full name and age against reliable historical references. The final answer must follow the exact capitalization and underscore format shown by TryHackMe.
7. Save a small evidence trail: clue from each artifact, search phrase/source, postal-code confirmation, and the source supporting the identity and age.

## Common trap

The envelope's damaged handwriting can resemble another number. Resolve the postal code using the address and story context, then confirm with a French postal reference; do not rely on visual resemblance alone.

## Reading a damaged postal code

**Practice scenario** · A handwritten digit has two plausible readings and the clipping refers to a nearby town.

The newspaper’s publication location may differ from the envelope destination. Keep evidence from the three documents distinct.

**How to verify** · Transcribe uncertain characters with brackets. Compare both readings against the street and municipality, then use the letter’s date to check historical plausibility.

[Back to Easy rooms](../README.md)
