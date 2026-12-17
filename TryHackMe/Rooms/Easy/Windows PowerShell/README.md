# Windows PowerShell

## Room summary

This completed beginner room introduces PowerShell as both an interactive shell and scripting language. It progresses through basic syntax and cmdlets, filesystem tasks, object pipelines, system and network information, real-time analysis, and scripting.

## Environment and command style

Use the room's Windows machine or embedded terminal. PowerShell cmdlets typically use a `Verb-Noun` form and return objects, so pipelines can filter structured properties rather than parsing plain text.

## Walkthrough

### 1. PowerShell basics

Open the shell and inspect command help with `Get-Help`; use `Get-Command` to discover cmdlets. Practice commands such as `Get-Location`, `Get-ChildItem`, and `Set-Location`. Confirm the current directory before reading or changing files.

### 2. Files and directories

Navigate the supplied filesystem, list items, and inspect file contents with PowerShell's built-in commands. Use variables to store paths and results. Prefer explicit paths in scripts so the result does not depend on the current working directory.

### 3. Pipeline, filtering, and sorting

Pass command output to another cmdlet with `|`. For example:

```powershell
Get-Process | Sort-Object CPU -Descending | Select-Object -First 5
Get-Service | Where-Object Status -eq 'Running'
```

Understand that the pipeline passes objects with properties. Use `Select-Object`, `Where-Object`, and `Sort-Object` to shape the output.

### 4. System and network information

Use the room's commands to inspect operating-system details, processes, services, interfaces, and network configuration. Record which cmdlet or property answers each question and distinguish local configuration from remote connectivity tests.

### 5. Real-time system analysis

Observe process and service state, then correlate findings. A process name alone is not proof of malicious activity; validate its path, account, parent process, and behavior against the room context.

### 6. Scripting

Review the provided script line by line. Identify variables, parameters, conditions, loops, and pipeline behavior. Test small changes in the lab and verify output. Do not run unknown scripts blindly.

## Takeaway

PowerShell is useful for administration, automation, and security investigation. Cmdlet help, object-aware pipelines, explicit paths, and careful script review make its output more reliable and safer to use.

## Why sorting after formatting fails

**Practice scenario** · A PowerShell pipeline formats process output before sorting it by CPU.

Format-Table emits formatting instructions. Sort-Object needs the original process objects with their CPU properties.

**How to verify** · Compare `Get-Process | Sort-Object CPU -Descending | Select-Object -First 5 Name,CPU` with the display. CPU here is accumulated processor time.

[Back to Easy rooms](../README.md)
