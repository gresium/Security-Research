# What the Shell?

**Difficulty:** Easy
**Platform:** TryHackMe

## What the room teaches

How shells work and how to use bind and reverse connections in a deliberately vulnerable lab. It covers listener setup, connecting back, and stabilizing an interactive shell.

## Tools

- **Netcat (nc):** listener and basic TCP connection tool.
- **Target shell and AttackBox terminal:** run only against the room's assigned machine.
- **Python (where available):** can improve a basic shell's interactivity.

## Step-by-step lab workflow

1. Start the target and copy its IP. Check the task instructions for the required port, shell type, and whether the target expects a bind or reverse connection.
2. For a reverse shell, start a listener on the AttackBox: `nc -lvnp <PORT>`. In the lab's vulnerable command-execution point, run the exact callback command provided or requested by the task, substituting your AttackBox VPN IP and port.
3. For a bind shell, connect to the target service with `nc <TARGET_IP> <PORT>` when the room says it is listening.
4. If the connection opens but input behaves poorly, try `python3 -c 'import pty; pty.spawn("/bin/bash")'` inside the lab shell, then follow the room's terminal upgrade instructions.
5. Test basic commands such as `whoami`, `pwd`, and `id` to confirm the session and account context.
6. When the task asks for a file or flag, locate only the room's target evidence; save the commands and output that justify your answer.
7. Close the session and stop the target when finished. Never use callback commands on systems outside the authorized room.

## Shell workflow and troubleshooting
In the room's authorized target, first identify the service and port involved, then determine whether the task asks for a bind shell or reverse shell. A bind shell listens on the target; a reverse shell connects back to the listener you control. Check target and callback addresses carefully, and confirm that the lab network permits the chosen direction. After connecting, determine whether the shell is interactive and which user it runs as. If the terminal is unstable, use only the stabilization method taught in the room and verify that it does not alter the target state. Keep listener output, connection details, and proof of the resulting user context as evidence.

## Who initiated the connection?

**Practice scenario** · Two hosts exchange shell traffic. Most bytes travel from the server to the workstation.

Byte counts describe data volume. The first TCP SYN without ACK identifies the initiator for an ordinary handshake.

**How to verify** · Match the connection time and endpoint pair to process telemetry. If capture began midstream, mark initiation unknown.

[Back to Easy rooms](../README.md)
