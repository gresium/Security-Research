# JavaScript: Simple Demo

**Difficulty:** Medium  
**Platform:** TryHackMe  
**Room:** [JavaScript: Simple Demo](https://tryhackme.com/room/javascriptsimpledemo)

## What you learn

This Pre Security room builds a simple number-guessing program through successive JavaScript versions. You practise reading variables, functions, conditions, loops, user input, and random-number logic, then run the scripts with Node.js.

## Tools

- TryHackMe AttackBox or the room VM
- Node.js and a terminal
- The supplied `JavaScript-Demo` files (versions `guess_v1.js` through `guess_v4.js`)

## Room workflow

1. Open the room VM and locate the project directory, typically `/home/ubuntu/JavaScript-Demo`. List the files before editing so you know which version the current task refers to.
2. Read each version in order. Trace how the target number is generated, how a guess is obtained, and what happens for a correct or incorrect guess.
3. Run the requested version with Node.js, for example `node guess_v3.js`. Follow the prompts and compare the program's output with the source.
4. For questions about a variable or function, search the relevant file and follow its use. In particular, distinguish the guess value, the target number, and the counter updated after a wrong guess.
5. When a task asks you to fix or improve a version, change only the requested logic, then rerun it with correct, incorrect, and boundary inputs.
6. Record the filename and observed behavior for each answer; do not infer a variable name from a later version if the task refers to an earlier script.

## Notes

The versions are intentionally incremental. A behavior missing from an early script may be added later, so anchor each answer to the exact file and task.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/javascriptsimpledemo)
- [TryHackMe Software Basics module](https://tryhackme.com/module/software-basics)
- [Independent room walkthrough with the supplied script workflow](https://ivaylo-atanassov.com/blog/java-script-simple-demo/)