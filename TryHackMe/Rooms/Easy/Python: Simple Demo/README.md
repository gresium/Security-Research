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

1. Trace the first comparison for 49, 50, 79 and 80. Mark whether execution enters the first branch before examining elif.
2. For score 80, stop as soon as the first branch succeeds. Python skips the remaining alternatives once it chooses a branch.
3. Place the 80 threshold first and repeat all four rows. Changing one boundary at a time shows whether equality is included.

**How to verify** · 49 falls below both thresholds, 50 and 79 enter the middle band and 80 enters the top band. A failure only at 80 suggests a strict greater-than comparison.

[Back to Easy rooms](../README.md)
