# CyberChef: The Basics

## Room objective
This completed tool room uses CyberChef recipes to decode, transform, and inspect data. It teaches how to build a reproducible sequence of operations and how to distinguish encoding from encryption or compression.

## Workflow
1. **Preserve the original input.** Copy the supplied string or file into the input pane and identify whether it is text, hex, Base64, URL-encoded data, or binary.
2. **Apply one operation at a time.** Try a transformation supported by evidence, such as From Base64 or URL Decode. Inspect output after each stage instead of stacking arbitrary operations.
3. **Use “Magic” cautiously.** Automatic detection can suggest operations but may produce plausible-looking false output. Verify with known structure, file signatures, or room context.
4. **Build a recipe.** Add operations in order and note parameters. Encoding chains are order-sensitive; reverse the sequence to decode.
5. **Inspect files safely.** Use file metadata and byte signatures before interpreting content. Do not execute extracted files.
6. **Export reproducibly.** Save the recipe or record each operation and parameter so the transformation can be repeated.

## Key distinction
Encoding is reversible representation; encryption requires a key; hashing is designed to be one-way. CyberChef can transform data but cannot recover information that is absent or cryptographically protected without the key.

## Reproducible recipe method
Preserve the input and note its source. Apply one operation at a time, using evidence to choose Base64, URL decode, hex conversion, decompression, or another transform. Inspect output after each step and stop when structure is understood. Save operation order and parameters because order matters. If output remains unreadable, check file type/character encoding rather than applying random decoders. Never treat decoded content as safe to execute.

## Why the recipe order matters

**Practice scenario** · The string 53476b3d contains hexadecimal digits.

1. Paste 53476b3d into CyberChef as plain text. Drag From Hex into the recipe and check the four decoded bytes before adding another operation.
2. Read the intermediate text SGk=. Its alphabet and trailing padding suggest Base64. Add From Base64 below From Hex.
3. Verify the output by reversing the order with To Base64 followed by To Hex. Remove spaces when comparing hex strings.

**How to verify** · The output is Hi. If the first step produces unreadable bytes, check that you did not paste quotation marks or apply From Base64 first.

[Back to Easy rooms](../README.md)
