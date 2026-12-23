# Day 16 — Registry Furensics

**Room:** Registry Furensics  
**Focus:** Windows registry forensics  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I loaded the supplied SOFTWARE hive and its transaction logs in Registry Explorer. To identify software installed before the abnormal activity, I navigated to:

```text
HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall
```

I sorted the entries by install date and compared them with the incident start date. The application installed at the relevant time was the lead. I then loaded the user's `NTUSER.DAT` hive and checked UserAssist, which records user-launched programs:

```text
HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\UserAssist
```

This confirmed the full path from which the user launched the installer. Finally, I checked the machine's Run key for persistence and read the value associated with the suspicious application. Combining install time, execution artefact, and startup entry gave a stronger timeline than any single registry key.

## Answers and findings

- - Application: `Dronemanager Updater`
- - Executed installer: `C:\Users\dispatch.admin\Downloads\DroneManager_Setup.exe`
- - Persistence value: `C:\Program Files\DroneManager\dronehelper.exe" --background`

## What I learned

Windows registry forensics is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author | Gresa Hisa**

</div>
