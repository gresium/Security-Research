# SQLMap: The Basics

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

Using sqlmap to validate SQL injection in a deliberately vulnerable application. The room introduces request targeting, parameter selection, database fingerprinting, and controlled enumeration.

## Tools

- **sqlmap** on the AttackBox.
- **Browser/Burp Suite:** find and save the exact request and identify the candidate parameter.
- **TryHackMe target:** the only permitted target for these commands.

## Step-by-step workflow

1. Start the room machine and browse the application. Identify the page that accepts a record ID or other input, then save a baseline request.
2. Test the identified URL and parameter only: `sqlmap -u 'http://<TARGET>/<PATH>?<PARAM>=<VALUE>' -p <PARAM> --batch`. Replace placeholders with the room's actual values.
3. Read the output to determine whether the parameter is injectable and which database is detected. Do not treat a tool's generic warning as proof; check the injection result.
4. If the task asks for database names, use `--dbs`; for a chosen database, use `-D <DB> --tables`; for a chosen table, use `-D <DB> -T <TABLE> --columns`.
5. Retrieve only the room data the task requests, with `--dump` scoped to the named table if instructed. Avoid destructive options such as `--dump-all`, `--os-shell`, or write operations.
6. Correlate the tool output with the exact request and answer the questions. Record the parameter, injection type/database, and evidence.
7. Defensive lesson: use prepared statements, least-privileged database credentials, and generic client-facing errors.

## Reference

[TryHackMe: SQLMap - The Basics](https://tryhackme.com/room/sqlmap)