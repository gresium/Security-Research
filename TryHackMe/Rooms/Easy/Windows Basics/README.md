# Windows Basics

## Room objective
This completed Windows introduction familiarizes learners with the desktop, user accounts, filesystem, settings, and built-in administration tools. It establishes the navigation and observation skills needed before command-line and security-investigation rooms.

## Walkthrough
1. **Orient on the desktop.** Identify the Start menu, taskbar, notification area, search, and File Explorer. Use the interface to locate system settings rather than changing unknown options.
2. **Inspect the filesystem.** Navigate common locations such as user profiles and system directories. Distinguish a user's home folder from shared system paths and note that hidden items may not appear by default.
3. **Check identity and permissions.** Identify the signed-in account and understand that administrator membership grants broader system changes. Use standard-user access for routine work.
4. **Use built-in management tools.** Explore Settings, Control Panel, Task Manager, and system-information views referenced by the room. Record the purpose of each; avoid ending unknown processes.
5. **Observe security controls.** Locate Windows Security, firewall, updates, and User Account Control. Understand what each protects and how status can be checked.
6. **Practice safe navigation.** Open only room-provided files, read prompts before approving changes, and distinguish a dialog asking for elevation from a normal application prompt.

## Notes
Record the account context, paths visited, and the management tool used for each task. The graphical interface is useful for orientation, but administrative and forensic tasks often require verifying the same state with command-line tools or logs.

## Practical navigation notes
Use File Explorer to compare a user's profile with system-wide locations; do not assume files visible to one account are visible to every user. In Task Manager, inspect process name, publisher, resource use, and user context before ending a process. Use Settings/Control Panel to locate firewall, update, and account controls, but verify the final state instead of relying on a wizard's completion message. When Windows requests elevation, check which account is being elevated and whether the action is expected. This distinction matters in later labs because a graphical desktop can be open under a standard user while an elevated process runs separately.

## Which Windows identity owns the process?

**Practice scenario** · The desktop shows an ordinary user but a background task runs as SYSTEM.

Task Manager's Details view can show user name, PID and executable. Services often use identities independent of the desktop session.

**How to verify** · Match the PID to a service and record its configured account. Check start time because Windows can reuse PIDs.

[Back to Easy rooms](../README.md)
