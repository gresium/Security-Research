# Data Encoding

**Difficulty:** Easy  
**Platform:** TryHackMe

## Room overview

Explains how character encodings map numbers to text, including ASCII and Unicode. It also covers why mismatched encodings can produce unreadable text and how encoding issues can affect security.

## What the room teaches

Explains how character encodings map numbers to text, including ASCII and Unicode. It also covers why mismatched encodings can produce unreadable text and how encoding issues can affect security.


## Tools and how to use them

CyberChef or Python for provided sample strings.

## Room workflow

1. Read the task's byte sequence and identify whether it is presented as binary, hex, Base64, or text.\n2. Use the matching CyberChef operation or Python bytes conversion to decode only the provided sample.\n3. Compare ASCII's limited character set with Unicode code points and UTF-8's variable-length byte encoding.\n4. If the output is garbled, check whether the bytes are being interpreted with the wrong character encoding.\n5. Distinguish encoding (reversible representation) from encryption (key-based secrecy) and hashing (one-way digest).\n6. Record the input representation, operation, and decoded result used for each answer.

## Notes to keep

- Record each task number, the exact command or interface action, and the evidence that supports your answer.
- Replace example placeholders with the values provided by this room; do not test systems outside the lab.

## Reference

[Find the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Data%20Encoding%22)
