# Race Conditions

[Medium rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Did the program use the same file it checked?**

## Evidence review

1. Read the supplied C source in walk, run and sprint side by side. For each program write down the file reference used during validation and the reference later used for the operation. A path is a name resolved by the filesystem. A descriptor refers to an opened object.
2. Mark the exact point at which each decision becomes binding. Compare the identity and permissions associated with validation and use. A second resolution of a name may refer to a different object. The booking example below illustrates the same stale-decision problem without file operations.

## Why a final balance can hide a race

> **Illustrative evidence** · Two workers read one remaining seat. Both approve a booking and each writes zero.

1. Make two columns for worker A and worker B. Enter a read of one available seat in both columns before recording either write. This captures the shared starting state.
2. Write each booking confirmation on its own row and then each assignment of zero. Count confirmed records separately from the remaining-seat field.
3. Compare that sequence with a transaction that reserves a seat only when capacity remains and creates a confirmation only on success. The check and change must be indivisible.

**Interpretation** — The faulty sequence creates two confirmations while showing zero remaining. The same principle explains why a file check must refer to the same object later used in walk, run and sprint.

## Assessment

> **Potential impact** · A privileged operation may affect an object outside the original authorisation decision if the checked identity is no longer the one used.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use an appropriately restricted open operation, validate the opened object and retain the same descriptor. Minimise the period of elevated privilege. |

## Retest

Review each corrected program against object-identity invariants. Confirm that disallowed file types are rejected and that errors release resources without a partial write.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Medium rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
