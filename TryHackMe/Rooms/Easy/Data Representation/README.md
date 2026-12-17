# Data Representation

## Room objective
This completed room explains how computers represent information using bits and how binary, decimal, and hexadecimal values relate. It develops the conversion skills used when reading addresses, memory values, and encoded data.

## Worked method
1. **Read a bit pattern by place value.** In binary, each position represents a power of two, from (2^0) at the right. Add the positions containing 1 to convert to decimal.
2. **Convert decimal to binary.** Repeatedly divide by two and read remainders in reverse order, or build the value from powers of two. Check by converting back.
3. **Convert binary to hexadecimal.** Group bits into nibbles of four from the right, pad the left with zeros if needed, then map each nibble to 0–F. One hex digit corresponds to four bits.
4. **Convert hexadecimal to decimal.** Multiply each digit by its place value in base 16 and sum the results. Remember A–F represent decimal 10–15.
5. **Handle bytes and signed values.** A byte contains eight bits and represents 0–255 when unsigned. Signed interpretation depends on the encoding, commonly two's complement; do not infer signedness from the bit pattern alone.
6. **Apply to practical data.** Recognize hex in MAC addresses, memory dumps, color values, and network data. Distinguish a number's representation from text encoding or encryption.

## Verification
Show the conversion steps and verify in a second direction. Leading zeros may be omitted in a number, but they matter when a fixed-width field or byte representation is expected.

## Worked conversion checks
For binary `101101`, assign place values from the right: (1·2^0 + 0·2^1 + 1·2^2 + 1·2^3 + 0·2^4 + 1·2^5). For hex, group bits into four from the right: `0010 1101` becomes `2D`. Convert back to verify. Keep byte width when the task expects a byte; leading zeros may be significant in fixed-width data. When an IP or memory value is shown in hex, determine whether it is a number, an address, or raw bytes before converting it.

## Reading a signed byte

**Practice scenario** · The bit pattern 11111110 appears in a file.

Unsigned weights sum to 254. In eight-bit two’s complement the high bit contributes −128, giving −2.

**How to verify** · Check the field specification before converting. Hex FE preserves the original bits under both interpretations.

[Back to Easy rooms](../README.md)
