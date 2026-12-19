# Windows Basics

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why is the service running as someone else?**

## Evidence review

1. Open Task Manager → Details. Enable PID and User name. Compare processes sharing an image name. They may belong to different desktop or service sessions.
2. Open Services and choose Go to details on a running service. Compare the PID with the process view and the configured Log On account. Several services may share one process.

## Which Windows identity owns the process?

> **Illustrative evidence** · A background service is running while no matching desktop window is visible

1. Open Task Manager with Ctrl+Shift+Esc. In Services locate a running service and note its short name and PID.
2. Choose Go to details for that row. Check the user name and image because the logged-in desktop user need not own the service.
3. Return to Services and sort by PID. Look for other services sharing that same process before attributing an event to one component.

**Interpretation** — Several services can share one host process. If the PID changed, refresh both views and compare the service state before using the old number.

## Assessment

> **Potential impact** · Unnecessary service privileges expand the impact of a software fault.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Use a service-specific identity with access to its own working paths. |

## Retest

Check normal startup and an ordinary job, then inspect denial of an unrelated protected fixture.

<details>
<summary><strong>Room notes and original walkthrough</strong></summary>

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

</details>

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
