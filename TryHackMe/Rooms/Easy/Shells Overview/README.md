# Shells Overview

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which channel carries a command’s result?**

## Evidence review

1. Compare `tty` with `ps -p "$$" -o pid,ppid,comm` in Bash. One shows the terminal device, the other the running process and its parent.
2. Run true and false separately, following each immediately with `echo $?`. Neither normally prints anything. Their return codes differ. An intervening command would replace the value you want.

## A command ran with no visible output

> **Illustrative evidence** · A job reports zero visible lines yet produces a warning

1. In Bash run `printf 'ready\n'` followed by `printf 'warning\n' >&2`. Both appear on screen because the terminal receives both streams.
2. Run `printf 'warning\n' >&2` again and immediately inspect `echo $?`. The number describes the printing operation, not the severity of its text.
3. Compare the job runner’s stdout and stderr tabs. A panel that captures only stdout can hide a successful warning write.

**Interpretation** — The warning prints and the example status is normally zero. A blank output panel alone cannot establish that a command failed.

## Assessment

> **Potential impact** · A job wrapper capturing stdout alone may report an empty successful job while losing the real failure.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Capture exit status and both streams under the same job ID. Redact private arguments. |

## Retest

Use two harmless jobs with identical output and different return codes. The monitor should distinguish them.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed room explains what a command shell does, how common shells differ, and why shells matter when administering or investigating systems. It distinguishes a shell program from a terminal and introduces the command flow used in later labs.

## Walkthrough
1. **Map the layers.** A terminal provides input/output; the shell parses commands and starts processes; the operating system provides files, permissions, and process services. This explains why changing terminals does not necessarily change the active shell.
2. **Compare environments.** Review common Unix shells such as Bash and Zsh and Windows shells such as Command Prompt and PowerShell. Compare syntax, scripting features, built-in commands, and how each handles output.
3. **Run basic commands in the provided shell.** Confirm identity and location, list files, inspect help, and note which commands are built-ins versus external programs.
4. **Understand command composition.** Follow how arguments, pipes, and redirection pass data between commands. Output redirection can overwrite evidence, so verify filenames and preserve source data.
5. **Relate shells to security work.** A shell provides a command interface after authorized access, but it also enables powerful actions. Identify which account and privilege level a session has before issuing commands.
6. **Record limitations.** Shells may be restricted, non-interactive, or lack a TTY. A command's failure can arise from quoting, permissions, environment, or shell differences—not necessarily from the target itself.

## Takeaway
Know which interpreter is active, how it parses input, and what privileges it has. These checks make command-line work more reliable and reduce accidental changes.

## Practical comparison
Run the same basic task—identify the current user, list files, and print a variable—in the room's Unix and Windows shells. Compare how each shell quotes strings, expands variables, handles paths, and pipes output. Bash usually passes text streams; PowerShell commonly passes structured objects with properties. A terminal emulator is only the input/output window; changing the terminal does not necessarily change the shell process. For each exercise, identify the active interpreter from the prompt or process information before using syntax copied from another operating system.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
