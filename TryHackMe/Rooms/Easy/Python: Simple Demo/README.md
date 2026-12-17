# Python: Simple Demo

## Room objective
This completed guided exercise uses a compact Python program to show how statements, variables, and control flow work together. The goal is to understand the code path and reproduce the behavior, not just copy output.

## Walkthrough
1. **Read the whole script first.** Identify imports, variable assignments, input values, branches, loops, and function calls. Note the order in which values change.
2. **Trace execution.** For each statement, write the current values of relevant variables. If a loop is involved, track one iteration at a time and confirm the termination condition.
3. **Run the supplied program.** Use the room interpreter, compare actual output with your trace, and investigate any difference by checking types and branch conditions.
4. **Change one input.** Test a second allowed value and predict the output before running it. This reveals whether the behavior comes from fixed data or program logic.
5. **Explain the result.** Summarize the input, processing steps, and final output. Use print/debug output only as a temporary aid.
6. **Consider safe scripting habits.** Avoid executing unknown downloaded scripts, validate inputs, and distinguish demonstration code from production-ready error handling.

## Notes
Store the final code or pseudocode alongside an explanation of each meaningful line. A reproducible trace demonstrates understanding more clearly than a copied answer.

## A branch that never runs

**Practice scenario** · A demonstration checks score >= 50 before an elif for score >= 80.

A score of 90 satisfies the first condition, so Python skips the later branch.

**How to verify** · Trace 49, 50, 79 and 80 through the original order. Put the more specific threshold first and compare the boundary results.

[Back to Easy rooms](../README.md)
