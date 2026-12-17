# Race Conditions

## Room objective
This completed Linux challenge contains three independent SUID programs in the `walk`, `run`, and `sprint` directories. Each demonstrates a check-then-use timing flaw that can cause privileged code to operate on a path or file that changes after validation.

## Environment and tools
Connect to the room VM using the supplied SSH details. Use the Linux shell, `ls -l`, `cat`, and the supplied C source and binaries. Keep all experiments inside the challenge directories.

## Walkthrough

### 1. Inspect permissions and source
Start with `walk`, then inspect each challenge directory. Compare source and binary ownership/mode. The SUID bit means the program may run with its owner's effective privileges, so understand the code before executing it.

### 2. Find the check/use gap
Trace where the program verifies a file or path and where it later opens or uses that resource. Determine what can change between those two operations. The vulnerable condition is a race window, not merely a weak filename check.

### 3. Complete Walk
Follow the room's instructed method to repeatedly influence the relevant file/path during the narrow interval. Verify that the privileged program is operating on the intended challenge artifact before reading the result.

### 4. Apply the reasoning to Run and Sprint
Treat these as separate programs. Re-read their source and identify how each one's timing window differs; do not assume the same command or timing strategy works unchanged. Follow only the challenge's prescribed steps and avoid modifying unrelated system paths.

### 5. Verify each result
Read the corresponding protected flag only after the challenge program grants access. Record which directory and binary produced each result, then stop.

## Defensive lesson
Avoid privileged check-then-use logic on attacker-controlled paths. Use file descriptors and atomic operations, drop privileges as early as possible, and ensure the validated object is the same object later used.

## Why a final balance can hide a race

**Practice scenario** · Two workers read one remaining seat. Both approve a booking and each writes zero.

1. Make two columns for worker A and worker B. Enter a read of one available seat in both columns before recording either write. This captures the shared starting state.
2. Write each booking confirmation on its own row and then each assignment of zero. Count confirmed records separately from the remaining-seat field.
3. Compare that sequence with a transaction that reserves a seat only when capacity remains and creates a confirmation only on success. The check and change must be indivisible.

**How to verify** · The faulty sequence creates two confirmations while showing zero remaining. The same principle explains why a file check must refer to the same object later used in walk, run and sprint.

[Back to Medium rooms](../README.md)
