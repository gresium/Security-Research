# Day 14 — DoorDasher's Demise

**Room:** DoorDasher's Demise  
**Focus:** Container security  
**Status:** Completed

---

## Objective

I completed the room's practical investigation and recorded both the steps I followed and the evidence that answered the questions. The notes below describe the lab workflow so I can repeat the reasoning later, not just copy a result.

## Walkthrough

I reviewed the Docker basics, then inspected the lab's running containers with `docker ps`. I connected the deployment clue to the `deployer` container and opened a shell inside it:

```bash
docker exec -it deployer bash
```

Inside the container, I inspected the filesystem and found the room's restoration script in the root directory. I read the script before running it, then executed it in the training environment to restore the site and obtain the flag.

The bonus task was on the news page exposed on port 5002. I read the article and followed the hints in its text to identify that it contained a password for the deployer account. That password is a lab-only credential, so I have intentionally not copied it into this public write-up.

The security lesson was to check container privileges, mounted host paths, and exposed services: a container is an isolation boundary, but unsafe configuration can weaken that boundary.

## Answers and findings

- - Command to list running containers: `docker ps`
- - Docker image build instructions file: `Dockerfile`
- - Restoration flag: `THM{DOCKER_ESCAPE_SUCCESS}`
- - The bonus deployer password is a lab-only credential and is omitted.

## What I learned

Container security is easier to investigate when I connect each result to the evidence that produced it. I recorded the relevant command or UI location, checked the result in the lab, and kept assumptions separate from observations. Values that are room-only passwords or temporary credentials are omitted from this public write-up.

---

<div align="center">

**Author / Gresa Hisa**

</div>
