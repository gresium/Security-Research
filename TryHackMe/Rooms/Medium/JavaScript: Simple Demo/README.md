# JavaScript: Simple Demo

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does the guessing game reject the correct number?**

## Evidence review

1. Open the requested guess_v file and locate target generation, input collection and the comparison. Compare adjacent versions rather than using the last script to explain an earlier task.
2. Pause before the comparison. Record both operand types and whether the target was generated once per round or again inside the loop. Prompt input, cancellation and invalid numeric text are different states.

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

## Debugging the guessing game

> **Illustrative evidence** · The player enters 7 and the hidden number is 7, but strict equality fails.

1. Open the guess_v file named in the task. Locate input collection and pause before the equality comparison. Note where the random target was assigned.
2. Inspect the types of both operands. In a JavaScript console compare `'7' === 7` and `Number('7') === 7`. Strict equality considers the type as well as the value.
3. Handle null and blank text before conversion. Step through a second guess and confirm the target remains unchanged within that round.

**Interpretation** — The two comparisons return false and true. If both operands already have numeric type, check whether the target is being regenerated inside the loop.

## Assessment

> **Potential impact** · A type mismatch or changing target makes the game appear random even when the player supplied the intended value.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Convert validated input once and keep the target fixed for the round. Give cancellation its own exit path. |

## Retest

Use a known target in a local test. Compare the exact answer, one below, one above, blank input and cancellation. Check the number of guesses consumed.

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
