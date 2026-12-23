# Linux Shells

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does a child shell see an empty setting?**

## Evidence review

1. In Bash set `topic=reports` with a previously unused variable. Compare `echo "$topic"` with `echo '$topic'`. One expands the name while the other preserves the literal characters.
2. Run `bash -c 'echo "$topic"'`, then `export topic` and repeat. The outer single quotes delay expansion until the child runs. Export controls which values it inherits.

## Which shell expands the variable?

> **Illustrative evidence** · label='blue sky'

1. Enter `label='blue sky'` in Bash. Keep the assignment in the same terminal because another shell may not inherit it.
2. Run `printf '<%s>\n' "$label"`. Each pair of brackets marks one argument passed to printf.
3. Repeat with `printf '<%s>\n' $label` and then `printf '<%s>\n' '$label'`. The first permits splitting and the second prevents expansion.

**Interpretation** — Expect one bracketed phrase, then two separate words, then the literal $label. If the middle result stays together, confirm you are using Bash with default IFS.

## Assessment

> **Potential impact** · A child program may silently fall back to an unintended configuration.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Pass required settings explicitly and reject missing values before processing files. |

## Retest

Compare unset, empty and two-word values. Verify the first two trigger documented handling and the third remains one argument.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room introduces Linux shell environments and the command interpreter used to interact with an operating system. It builds on terminal navigation and focuses on how shell commands, processes, variables, and scripts fit together.

## Tools and concepts
Linux terminal, Bash or the shell provided by the room, command help, environment variables, pipes, redirection, and simple scripts.

## Walkthrough
1. **Identify the shell.** Inspect the current user and shell environment, then distinguish the terminal emulator (the interface) from the shell (the program interpreting commands).
2. **Run commands and inspect exit status.** Execute the room's basic commands, observe stdout and stderr, and check `$?` immediately after a command when success or failure matters.
3. **Use variables and expansion.** Assign a variable, reference it with `$`, and compare quoted and unquoted values. Single quotes preserve literal text; double quotes allow variable expansion.
4. **Combine commands.** Use pipes to pass stdout to another program and redirection to save output. Understand the difference between `>` (overwrite), `>>` (append), and `2>` (stderr).
5. **Inspect processes and environment.** Use the room's shell commands to see the current user, working directory, and running commands. These details explain why a command behaves differently across accounts or directories.
6. **Read and run a simple script.** Inspect each line before execution, identify the interpreter and arguments, and use the room's execution method. Verify the script's output rather than assuming it ran correctly.

## Key distinction
A shell can be interactive or non-interactive. Security work often uses both: interactive shells for investigation and scripts for repeatable automation. Treat shell input as executable and quote untrusted values carefully.

## Command execution details
A shell parses tokens, expands variables and globs, then starts a built-in or external program. For example, `echo "$HOME"` expands a variable inside double quotes, while single quotes preserve the literal dollar sign. Use `command1 | command2` when the second command should process the first command's standard output; use `2>` to redirect error output separately. Check `echo $?` immediately after a command to inspect its exit status. When reading scripts, trace variables and the current directory before execution. A non-interactive shell may not load the same profile as an interactive terminal, so environment-dependent commands can behave differently.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
