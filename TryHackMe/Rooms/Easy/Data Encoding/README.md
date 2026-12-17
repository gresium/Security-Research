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

## Identify encoding without guessing
Inspect the string's character set and shape: Base64 commonly uses a restricted alphabet and may end with padding; percent-encoding uses `%HH` byte escapes; hexadecimal represents each byte with two hex digits. Decode one layer at a time and inspect the output type. If the result is still unreadable, check whether it is compressed, uses a different character encoding, or is genuinely encrypted. Preserve original bytes to avoid corrupting evidence. A successful decode only changes representation; it does not establish authenticity or confidentiality.

## Practical analysis workflow

Reproduce each task in a small script or console expression and inspect both the value and its type. Trace input through the relevant statements, noting where coercion, scope, control flow, or a function call changes the result. For debugging, reduce the example to the smallest failing case, add a print or debugger breakpoint, and rerun it.

When you write a fix, explain the underlying rule instead of only recording the final output. Test a normal input, a boundary value, and an invalid input. Keep secrets and environment-specific paths out of committed examples, and make sure snippets are clearly marked as illustrative when the room's exact answer depends on its provided files.
