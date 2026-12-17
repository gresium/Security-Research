# Metasploit: Meterpreter

## Room objective
This completed room introduces Meterpreter as an interactive post-exploitation session and practices session management, system discovery, file transfer, and privilege context in a controlled target.

## Walkthrough
1. **Open the correct session.** List current sessions and interact with the session ID assigned by the room. Verify the target host and user before issuing commands.
2. **Learn the interface.** Use Meterpreter help and system information commands to understand available functionality. Meterpreter commands differ from shell commands; use `shell` when the room requires the operating-system shell.
3. **Inspect host context.** Record username, operating system, architecture, and privilege level. Do not assume that an established session is administrator/root.
4. **Manage the session.** Background a session when switching tasks, return using its ID, and close it when finished. Avoid confusing backgrounding with terminating.
5. **Transfer or inspect files only as needed.** Follow the room's file-transfer task and verify the destination, size, and integrity. Do not collect unrelated files.
6. **Complete the room's post-exploitation tasks.** Use the requested commands, capture concise evidence, and explain what each result indicates about access.
7. **Clean up.** Close sessions and remove artifacts if the room instructs you to do so.

## Takeaway
A Meterpreter session is a privileged capability whose permissions depend on how it was obtained. Record the session context and use each command only to meet the lab objective.

## Session handling details
List sessions before interacting and use the exact session ID. Record target hostname, username, OS, and architecture. Distinguish a Meterpreter command from a shell command; use help and the room's task instructions. Background a session when returning to the console; do not confuse background with close. When the room asks for a file or system detail, collect only that evidence and verify the output path. Close sessions and remove lab artifacts as directed.

## Attributing a lab session

**Practice scenario** · A session record names one user while endpoint logs show a service process.

1. Record the session start time, host ID and reported identity. Preserve the timezone because short-lived processes can otherwise be misattributed.
2. Match the network event to the process creation record using PID and start time. PID alone can refer to a later process.
3. Compare the execution token owner with the signed-in desktop account. Services can act under separate identities.

**How to verify** · Report the process owner separately from the interactive user. If token information is missing, avoid a claim about effective privileges.

[Back to Easy rooms](../README.md)
