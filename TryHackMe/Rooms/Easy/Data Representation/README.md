# Data Representation

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why do two tools give different values for one byte?**

## Evidence review

1. Fix the width at eight bits. Preserve leading zeroes when converting to hexadecimal. Unsigned values span 0 through 255.
2. Evaluate `int.from_bytes(bytes.fromhex("FE"), "big", signed=True)` in Python. Repeat with signed=False. The bit pattern is unchanged even though the two interpretations are −2 and 254.

## Reading a signed byte

> **Illustrative evidence** · Binary 10010110

1. Write the place values 128, 64, 32, 16, 8, 4, 2, 1 above the bits. Add only the positions containing one.
2. Split into 1001 and 0110. Convert each group independently to get the hexadecimal representation without changing the bits.
3. For signed eight-bit two’s complement subtract 256 from the unsigned value because the top bit is set.

**Interpretation** — Unsigned 150, hexadecimal 96 and signed −106 describe the same byte. If you got −22, you treated the leading bit as a separate sign.

## Assessment

> **Potential impact** · A signed error sentinel could be displayed as a large positive measurement.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Document field width, signedness, units and reserved values in the data contract. |

## Retest

Compare 00, 7F, 80 and FF at both ends. The signed results should be 0, 127, −128 and −1.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
