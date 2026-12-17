# Python Basics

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

## Practical analysis workflow

Reproduce each task in a small script or console expression and inspect both the value and its type. Trace input through the relevant statements, noting where coercion, scope, control flow, or a function call changes the result. For debugging, reduce the example to the smallest failing case, add a print or debugger breakpoint, and rerun it.

When you write a fix, explain the underlying rule instead of only recording the final output. Test a normal input, a boundary value, and an invalid input. Keep secrets and environment-specific paths out of committed examples, and make sure snippets are clearly marked as illustrative when the room's exact answer depends on its provided files.
