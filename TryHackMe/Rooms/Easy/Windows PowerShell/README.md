# Windows PowerShell

[Easy rooms](../) · [Evidence review](#evidence-review) · [Assessment](#assessment) · [Retest](#retest)

**Why does the order of PowerShell pipeline commands matter?**

## Evidence review

1. Read the output of Get-Member on a process object. Identify a numeric property, a display name and a method. The pipeline normally passes objects rather than the printed table.
2. Follow the object type after sorting, selecting properties and formatting. Formatting belongs at the end because later commands otherwise receive formatting instructions instead of process records.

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

> **Illustrative evidence** · A PowerShell pipeline formats process output before sorting it by CPU.

1. Run `Get-Process | Select-Object -First 1 | Get-Member` in PowerShell. Locate the CPU property before adding any display commands.
2. Run `Get-Process | Sort-Object CPU -Descending | Select-Object -First 5 Name,CPU`. Sort before selecting five so the ranking considers all processes.
3. Append Format-Table only after sorting and selection. Formatting converts objects into display instructions and changes what later commands receive.

**Interpretation** — The CPU column shows accumulated processor seconds. For current utilisation compare a time-based counter instead of interpreting these values as percentages.

## Assessment

> **Potential impact** · A monitoring script may silently sort the wrong data and report an inaccurate top-process list.

| Report field | Assessment |
| --- | --- |
| Evidence status | Illustrative assessment. A confirmed finding requires the corresponding room evidence. |
| Recommended change | Preserve typed data until the final display or structured export. Label cumulative CPU time accurately. |

## Retest

Compare numeric values 2 and 10 in both console and exported results. Verify numeric ordering and consistent units.

[Back to Easy rooms](../)

---

<div align="center">

**Author / Gresa Hisa**

</div>
