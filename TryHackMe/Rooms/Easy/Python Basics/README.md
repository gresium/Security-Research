# Python Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**How many times did the loop really run?**

## Evidence review

1. Write the initial state above a trace table. Give the loop variable and accumulator different columns. A loop can visit the right values and still compute the wrong total.
2. Expand the range to a list before summing. Record the accumulator immediately after every iteration. Compare the final total with the built-in sum on the same range.

## Why the last value is missing

> **Illustrative evidence** · A loop over range(1, 4) produces three values.

1. In Python evaluate `list(range(1, 4))`. Expanding the range exposes its actual members before any calculation.
2. Set `total = 0`. For each value add it to total and write the new total in a second column. This separates the current item from accumulated state.
3. Compare the last value with `sum(range(1, 4))`. Change only the stop value to 5 and predict the extra contribution.

**Interpretation** — The totals are 1, 3 and 6. Including 4 raises the sum to 10. A total of 3 often means the accumulator was reset inside the loop.

## Assessment

> **Potential impact** · An exclusive endpoint can leave the last record out of a report without raising an error.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use explicit interval conventions and keep initialisation outside the loop. |

## Retest

Check an empty range, a one-item range and a boundary ending at four. Verify both iteration count and sum.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed programming room introduces Python syntax and the building blocks used in small automation scripts: variables, data types, input/output, conditionals, loops, functions, and collections.

## Walkthrough
1. **Run and inspect code.** Use the room's interpreter and identify which lines execute. Read errors carefully; Python reports line and exception type.
2. **Work with values.** Practice strings, integers, floats, booleans, lists, and dictionaries. Convert types explicitly when reading text input.
3. **Add decisions.** Use `if/elif/else` and comparison operators. Test boundary values so a condition's true/false behavior is clear.
4. **Repeat operations.** Use `for` for iterating over a sequence and `while` when repetition depends on a condition. Ensure a while loop's state changes to avoid an infinite loop.
5. **Create functions.** Define inputs as parameters, return results, and keep one purpose per function. Distinguish printing a value from returning it.
6. **Process data.** Use lists and dictionaries to store multiple values; access elements and keys safely. Apply the room's string and file operations to sample data.
7. **Debug and validate.** Use small test inputs, print intermediate values, and check expected output. Handle missing or malformed input instead of assuming it is valid.

## Security connection
Scripts often process files, network data, and credentials. Validate input, avoid embedding secrets, use safe file paths, and inspect code before running it.

## Test each construct
Use a tiny script to print variable values before and after a condition or loop. For a `for` loop, identify the iterable and number of iterations; for a `while` loop, identify the condition and the state change that guarantees termination. When reading input, convert it explicitly and handle invalid values. Use functions with parameters and return values to separate logic from output. Re-run with normal, boundary, and invalid inputs to validate behavior.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
