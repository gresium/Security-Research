# Data Encoding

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