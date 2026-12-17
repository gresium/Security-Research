# Mr. Phisher

**Difficulty:** Easy
**Platform:** TryHackMe
**Official room:** Mr. Phisher

## Overview

This phishing and malware-analysis challenge asks you to inspect a macro-enabled Word document and recover a hidden flag. The document’s VBA macro stores numbers and decodes them with an index-based XOR operation. Analyze the macro statically; do not enable or execute it.

## Tools

- TryHackMe lab desktop or a local analysis VM.
- `unzip`, `file`, and an archive viewer for the supplied ZIP.
- LibreOffice or Microsoft Office in protected view only if you need to inspect the document visually; keep macros disabled.
- `olevba` from oletools to extract and review VBA without running it.
- Python 3 to reproduce the macro’s decoding logic.

## Step-by-step analysis

### 1. Extract the provided archive

The room supplies a ZIP containing the macro-enabled document. In the lab terminal, locate the download and inspect it before extraction:

```bash
cd ~/Downloads
ls -lh
file mr-phisher.zip
unzip -l mr-phisher.zip
mkdir -p ~/mrphisher
unzip mr-phisher.zip -d ~/mrphisher
cd ~/mrphisher
ls -lh
file *
```

If the room places the ZIP in a different directory or uses a different filename, use that exact path. The expected document is named `MrPhisher.docm`.

### 2. Inspect the document safely

A `.docm` file can contain VBA macros. Do not enable macros or click any prompt asking to run them. First inspect the file’s metadata and macro source:

```bash
olevba MrPhisher.docm
```

Review the macro text for variables containing a numeric array, a loop using the current index, an XOR operation, and a character conversion. The goal is to understand the transformation from source code, not execute the macro.

If `olevba` is not installed, inspect the document package as an archive and examine its VBA project with an appropriate static-analysis tool. Do not run extracted macro code.

### 3. Reproduce the decoding in Python

The room’s macro applies XOR between each array value and its zero-based index, then converts the result to a character. Reproduce that logic with the supplied script:

```python
a = [102, 109, 99, 100, 127, 100, 53, 62, 105, 57, 61, 106, 62, 62, 55, 110, 113, 114, 118, 39, 36, 118, 47, 35, 32, 125, 34, 46, 46, 124, 43, 124, 25, 71, 26, 71, 21, 88]
print(''.join(chr(n ^ i) for i, n in enumerate(a)))
```

Save it as `decode.py` and run:

```bash
python3 decode.py
```

The output is the room flag. Submit the decoded string exactly as printed.

### 4. Record the evidence

Document the archive name, extracted document name, macro location or relevant code pattern, and the Python transformation. This demonstrates why the result is supported by static analysis.

## Defensive takeaway

Treat unexpected macro-enabled Office documents as untrusted. Keep macros disabled by default, inspect documents in an isolated environment, and use email and endpoint controls to block or analyze suspicious attachments.

## Checking the XOR index by hand

**Practice scenario** · Suppose a VBA array starts at zero and contains 65, 67, 65. Each element is XORed with its index.

1. Read the VBA loop bounds without enabling the macro. Make three columns for index, stored value and decoded value. Here the first index is zero.
2. Apply XOR row by row. In binary, 67 is 01000011 and 1 is 00000001. Only the last bit changes, giving 01000010 or 66.
3. Convert each decoded number to a character. In Python check the example with `[chr(v ^ i) for i, v in enumerate([65, 67, 65])]`. The caret is XOR.

**How to verify** · The result is A, B, C. If the actual document behaves differently, check whether the loop index or a separate counter supplies the key.

[Back to Easy rooms](../README.md)
