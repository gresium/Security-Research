# Pickle Rick

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Which clues actually confirm an ingredient?**

## Evidence review

1. Create one evidence entry for each of the three ingredient objectives. Record where a clue appeared and what it implied. A mention of an ingredient may only describe another stage.
2. Compare the saved artefacts with the room’s completion indicators. Distinguish web content, a file reference and a confirmed item. Keep exact answers private.

## Sorting the ingredient clues

> **Illustrative evidence** · A clue mentions an ingredient while a separate lab screen shows its contents.

1. Create three rows corresponding to the requested ingredients. Give each row a clue, a confirming source and a confirmation state.
2. Label each existing screenshot as a hint or direct evidence. A filename mentioning an ingredient may only point to another part of the exercise.
3. Match duplicate references before counting completed items. Store the answers privately and keep the public explanation focused on evidence.

**Interpretation** — Two references to the same ingredient fill one row. An empty confirmation column shows exactly which conclusion still needs support.

## Assessment

> **Potential impact** · Treating clues as confirmed results can hide a missing objective and leave the underlying access boundary unexplained.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Describe which component should prevent unintended exposure of internal files and separate application content from private material. |

## Retest

Check that public content remains available while authorised regression fixtures cannot retrieve protected records through ordinary public views.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

## Room objective
This completed beginner CTF combines web reconnaissance, service enumeration, clue gathering, and command execution on an intentionally vulnerable Linux target. The objective is to follow evidence from the public website to the host and retrieve the room's ingredients.

## Walkthrough
1. **Enumerate services:** scan the assigned IP with Nmap, identify open ports and versions, and prioritize the web service. Save scan output.
2. **Inspect the site:** browse the home page, view source, inspect comments and referenced files, and check common discovery locations such as robots.txt. Record usernames or clues exactly as found.
3. **Find hidden web content:** use the discovered hints to guide directory/file enumeration with a room-appropriate wordlist. Validate each result manually; do not treat every status code as useful.
4. **Test the exposed input:** identify the vulnerable command-execution feature in the provided application. Use the room's clues to authenticate and issue only commands needed to enumerate the target.
5. **Locate the ingredients:** inspect the relevant user directories and files, checking permissions and reading the task-relevant content. Avoid broad collection of unrelated files.
6. **Escalate only as the room requires:** inspect sudo permissions or the provided privilege path, understand the command's effect, and retrieve the final requested item.
7. **Verify each answer:** match each ingredient to its source file and preserve a short record of the route used.

## Defensive lessons
Remove debug/secret comments, protect credentials, validate commands server-side, and restrict application privileges. A web process should not have broad host access.

## Investigation evidence chain
Start with Nmap output, then inspect the website source and common discovery files for clues. Use those clues to choose a small directory wordlist rather than brute-forcing blindly. Validate discovered paths in the browser. Once the room's command-execution input is located, test with harmless host-identification commands first, then use the provided clues to locate only the requested ingredients. Verify the user context and privilege path before retrieving the final item. The chain should show which evidence led to each next action.

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author | Gresa Hisa**

</div>
