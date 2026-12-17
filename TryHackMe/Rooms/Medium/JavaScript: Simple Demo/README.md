# JavaScript: Simple Demo

## Room objective
This completed Pre Security exercise builds a number-guessing game through successive scripts, `guess_v1.js` to `guess_v4.js`. The learning focus is reading and running JavaScript, tracking variables, functions, conditions, loops, user input, and random-number logic.

## Environment
Use the supplied room VM/AttackBox, Node.js, and the `JavaScript-Demo` directory.

## Walkthrough

### 1. Locate the correct version
List the project files and open the version named in the task. The files are incremental; a function or behavior present in v4 may not exist in v1. Keep the filename with each answer.

### 2. Trace the game state
For each version, identify how the target number is chosen, how the user's guess is read, and which variable records attempts. Follow where a variable is initialized, compared, and updated.

### 3. Run the script
Use the room terminal:

```bash
cd /home/ubuntu/JavaScript-Demo
node guess_v1.js
```

Follow the prompts and compare runtime behavior with the source. Repeat on the task's version rather than assuming every file behaves identically.

### 4. Examine control flow
Trace the correct-guess and incorrect-guess branches. In later versions, inspect the loop condition and how the attempt counter changes. Test a correct guess, an incorrect guess, and a boundary input when the task asks you to reason about behavior.

### 5. Explain the program
For each answer, cite the variable, function, or statement in the relevant file and explain its role. If asked to change a script, make the smallest requested change and rerun it.

## Notes
The successive versions are the lesson: compare them to see how functionality is added. Record observed output and source evidence, not a guessed answer based on a later version.

## Practical analysis workflow

Reproduce each task in a small script or console expression and inspect both the value and its type. Trace input through the relevant statements, noting where coercion, scope, control flow, or a function call changes the result. For debugging, reduce the example to the smallest failing case, add a print or debugger breakpoint, and rerun it.

When you write a fix, explain the underlying rule instead of only recording the final output. Test a normal input, a boundary value, and an invalid input. Keep secrets and environment-specific paths out of committed examples, and make sure snippets are clearly marked as illustrative when the room's exact answer depends on its provided files.
