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

The final counter looks valid while the booking table contains two confirmations. Both decisions used the same stale value.

**How to verify** · Check confirmed bookings against original capacity. Require an atomic reservation decision and verify that only one confirmation can commit.

[Back to Medium rooms](../README.md)
