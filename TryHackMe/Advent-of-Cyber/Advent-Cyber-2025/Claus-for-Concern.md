# Day 19 — Claus for Concern

**Room:** Claus for Concern  
**Focus:** ICS/Modbus  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I checked the room's SCADA overview and noted that Modbus TCP commonly uses port 502. In the practical, I created a reconnaissance script with the supplied PyModbus client, connected to the PLC, and read holding registers and coils. The register values showed the package type and system signature; coils showed whether verification, protection, emergency dump, audit logging, and self-destruct states were enabled.

I reviewed the results before making any changes. The lab indicated an Eggsploit signature, package type set to eggs, protection active, inventory verification disabled, and audit logging disabled. In the authorized simulation, I then used the supplied restoration procedure: disable the protection coil, restore package type, enable inventory verification and audit logging, and reread the state. The final checks confirmed Christmas restored and dangerous states cleared; the script then read the flag from the controller.

## Answers and findings

- - Modbus TCP port: 502
- - Restoration flag: `THM{eGgMas0V3r}`

## What I learned

ICS/Modbus is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
