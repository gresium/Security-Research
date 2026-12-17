# Linux CLI Basics

## Room objective
This completed hands-on room builds terminal fluency: navigating the filesystem, listing and reading files, creating or moving items, searching content, and checking basic system state. These are the everyday commands later used to inspect security-lab targets.

## Command workflow
1. **Orient yourself:** run `pwd` to confirm the working directory. Use `ls -la` to see normal and hidden entries, and `file NAME` to identify an unknown file type.
2. **Navigate:** use `cd DIR`; `cd ..` moves to the parent, while an absolute path starts at `/`. Confirm with `pwd` before any change.
3. **Read safely:** use `cat` for short files, `less` for long files, and `head`/`tail` to inspect the beginning or end. Avoid assuming a file is text before checking it.
4. **Manage files:** practice `mkdir`, `cp`, `mv`, and `rm` on the room's scratch files. Understand that `mv` can rename and `rm` removes without a recycle bin.
5. **Search:** use `find PATH -name 'pattern'` for filenames and `grep -Rni 'term' PATH` for text. Quote patterns with spaces and narrow the search path to avoid noisy output.
6. **Inspect permissions and identity:** use `whoami`, `id`, and `ls -l` to connect user/group ownership to read, write, and execute permissions.
7. **Use command help:** consult `man COMMAND` or `COMMAND --help`; options vary, so verify syntax in the lab's installed version.

## What to record
Capture the command, current directory, relevant output, and why it answered the task. Distinguish a relative path from an absolute path and note when hidden files or permissions affected the result.

## Command examples and checks
Use `pwd` before relative paths; `ls -la` to include hidden entries; `file sample` before opening an unknown file; and `less sample` for long text. Search names with `find . -type f -name '*.txt'` and search content with `grep -Rni 'needle' ./folder`. A pipe such as `ps aux | grep ssh` passes one command's output to another; `>` overwrites a file while `>>` appends. Before `mv`, `rm`, or `chmod`, print the target path and inspect it. If output is empty, check working directory, permissions, capitalization, and whether the item is hidden before concluding it does not exist.

## Why a relative path breaks

**Practice scenario** · A script opens reports/today.txt from home but fails inside reports.

1. Run `pwd` from the starting directory. If it shows /home/student, append the relative path to get /home/student/reports/today.txt.
2. After changing into reports, run `pwd` again. Appending the same argument now gives /home/student/reports/reports/today.txt. The shell starts from the current directory each time.
3. Compare `ls -l ./today.txt` with the original path in the new directory. Check the exact filename and capitalisation.

**How to verify** · A successful listing with ./today.txt explains the error. Use a stable base directory in scripts that may start in different folders.

[Back to Easy rooms](../README.md)
