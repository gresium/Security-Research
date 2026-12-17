# Pickle Rick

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

## Practical analysis workflow

Run the room's enumeration steps first and record the exposed services and versions. For each candidate weakness, connect the observed service to the room's stated vulnerability, verify prerequisites, and keep the exploit directed at the assigned machine. Capture the proof of initial access separately from proof of elevated access; they answer different questions.

Use the minimum commands needed to establish impact. Record the account context, relevant process or file evidence, and the cleanup or reset state. In a defensive summary, include the root cause, the vulnerable configuration, patch or mitigation, and a way to validate the fix without repeating the exploit.
