# Python: Simple Demo

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Python: Simple Demo](https://tryhackme.com/room/pythonsimpledemo)

## What you learn

This room builds a “Guess the Number” game in stages. The computer selects a number from 1 to 20, the user keeps guessing, and the program reports whether each guess is too high or too low. The tasks introduce variables, conditional statements, and iteration.

## Tools

- TryHackMe room terminal / AttackBox
- Python interpreter
- `guess_the_number.py`

## Room workflow

1. Read the task's starter code and run the baseline program with `python guess_the_number.py`.
2. In the variables task, identify the secret number, current guess, and any counter. Trace how each value changes.
3. In the conditional-statements task, implement comparisons that report “too high”, “too low”, or a correct guess.
4. In the iterations task, place the prompt and comparison inside a loop so the user can keep guessing until the correct number is found.
5. Test with guesses below, above, and equal to the chosen number. Confirm the loop exits on success and that the displayed attempt count matches the run.
6. Use the room's own values and output for answers; the goal is to understand the program, not to guess a flag from a walkthrough.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/pythonsimpledemo)
- [TryHackMe Software Basics module](https://tryhackme.com/module/software-basics)