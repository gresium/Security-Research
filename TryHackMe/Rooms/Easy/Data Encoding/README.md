# Data Encoding

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How can visually identical text have different hashes?**

## Evidence review

1. In Python inspect `[hex(ord(c)) for c in "e\u0301"]`. A single displayed glyph can contain multiple code points.
2. Compare the code point count with the length of the UTF-8 bytes. Decide whether a comparison concerns exact evidence bytes or normalised application text before transforming anything.

## Counting characters versus bytes

> **Illustrative evidence** · Python strings "é" and "e\u0301"

1. In Python set `a="é"` and `b="e\u0301"`. Compare `len(a), len(b)` to count code points in these strings.
2. Print `a.encode().hex(), b.encode().hex()`. The default UTF-8 representation reveals why identical-looking text can have different digests.
3. Run `import unicodedata as u` then `a == u.normalize("NFC", b)`. Normalisation makes the comparison explicit while leaving the originals intact.

**Interpretation** — The lengths are 1 and 2. The bytes are c3a9 and 65cc81. If both look identical in the terminal, trust the hexadecimal comparison.

## Assessment

> **Potential impact** · Different identifier forms may split accounts that staff believe refer to one person.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Specify a consistent comparison policy for identifiers while retaining original evidence bytes. |

## Retest

Check composed and decomposed forms through creation, search and display. Confirm the intended uniqueness rule holds.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room explores how bytes are mapped to characters and how data can be represented using ASCII, Unicode, binary, hexadecimal, and common encodings such as Base64. The key distinction is that encoding changes representation; it does not provide secrecy.

## Walkthrough
1. **Start with bytes.** Identify the input as text, a byte sequence, or an encoded string. A display may look like text while containing bytes that require another character set.
2. **Review ASCII and Unicode.** ASCII covers a limited character set; Unicode assigns code points for a much broader range. UTF-8 encodes Unicode code points into variable-length bytes.
3. **Convert representations.** Translate a short example between text and binary/hex, preserving byte order and leading zeros where relevant.
4. **Recognize Base64.** Decode only when the structure suggests it, and treat the result as data that may itself need interpretation. Base64 is reversible encoding, not encryption.
5. **Diagnose mojibake.** If bytes are decoded with the wrong character encoding, characters display incorrectly. Check the original bytes and intended encoding rather than repeatedly re-encoding corrupted text.
6. **Apply to security analysis.** Encodings can hide data from casual inspection but do not make it confidential. Decode suspicious data in a controlled environment and inspect file signatures before opening it.

## Notes
Record the original representation, operation used, resulting bytes/text, and character set. Avoid claiming that a string is encrypted merely because it is unreadable.

## Identify encoding without guessing
Inspect the string's character set and shape: Base64 commonly uses a restricted alphabet and may end with padding; percent-encoding uses `%HH` byte escapes; hexadecimal represents each byte with two hex digits. Decode one layer at a time and inspect the output type. If the result is still unreadable, check whether it is compressed, uses a different character encoding, or is genuinely encrypted. Preserve original bytes to avoid corrupting evidence. A successful decode only changes representation; it does not establish authenticity or confidentiality.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
