# Intro to Docker

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

Docker images, containers, and basic lifecycle. Introduces container images and containers and how Docker runs packaged applications. It also highlights isolation and configuration choices relevant to security.


## Tools and how to use them

Docker CLI in the provided lab.

## Room workflow

1. Check Docker availability with `docker version` and list running containers using `docker ps`.
2. Inspect local images with `docker images`; distinguish an image template from a running container.
3. Follow the task to run the specified container/image; use only the image and options provided by TryHackMe.
4. Inspect its status/logs with `docker ps -a` and `docker logs <CONTAINER>`.
5. If asked to enter a container, use `docker exec -it <CONTAINER> sh` (or the shell installed in that image).
6. Note exposed ports, mounted volumes, and environment settings; explain the risk of excessive privilege or sensitive host mounts.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Official TryHackMe room](https://tryhackme.com/room/introtodockerk8pdqk)
