# Intro to Docker

**Difficulty:** Easy  
**Platform:** TryHackMe

## What the room teaches

Docker images, containers, and basic lifecycle. Introduces container images and containers and how Docker runs packaged applications. It also highlights isolation and configuration choices relevant to security.


## Tools and how to use them

Docker CLI in the provided lab.

## Room workflow

1. Check Docker availability with `docker version` and list running containers using `docker ps`.\n2. Inspect local images with `docker images`; distinguish an image template from a running container.\n3. Follow the task to run the specified container/image; use only the image and options provided by TryHackMe.\n4. Inspect its status/logs with `docker ps -a` and `docker logs <CONTAINER>`.\n5. If asked to enter a container, use `docker exec -it <CONTAINER> sh` (or the shell installed in that image).\n6. Note exposed ports, mounted volumes, and environment settings; explain the risk of excessive privilege or sensitive host mounts.

## Notes to keep

Record each task number, the command or interface action, and the evidence that supports your answer. Replace placeholders with values provided by the room; keep testing within the assigned lab.

## Reference

[Search for the official TryHackMe room page](https://www.google.com/search?q=site%3Atryhackme.com%2Froom%20%22Intro%20to%20Docker%22)
