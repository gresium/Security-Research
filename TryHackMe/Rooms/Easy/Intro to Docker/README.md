# Intro to Docker

**Difficulty:** Easy  
**Platform:** TryHackMe  
**Room:** [Intro to Docker](https://tryhackme.com/room/introtodockerk8pdqk)

## What you learn

This hands-on room introduces Docker command syntax, deploying containers from images, building an image with a Dockerfile, and using Docker Compose to orchestrate services. The practical task applies those concepts to a small container workflow.

## Tools

- TryHackMe AttackBox or the room's Linux environment
- Docker CLI and Docker daemon
- A terminal and the Dockerfile / Compose files provided in the room

## Room workflow

1. Check that Docker is available with `docker version`. Read the task's supplied files and distinguish the image (build template) from a running container (instance).
2. Follow the task to pull or use the specified image, then run the requested container. Inspect its state with `docker ps` and `docker ps -a`.
3. Practise the lifecycle commands the task asks for: start, stop, remove, and inspect the container. Use `docker logs <container>` to examine its output.
4. Read the provided Dockerfile line by line. Identify the base image, copied files, working directory, and command that runs when a container starts.
5. Build and tag the image with the task's requested name, then run it and confirm the expected output.
6. For Compose, inspect the service definitions and use the room's instructed `docker compose` command to bring the application up/down. Note service names and port mappings.
7. Complete the final practical task using only the room's files and image. Be cautious with privileged mode, host mounts, exposed ports, and secrets in environment variables.

## Sources

- [Official TryHackMe room](https://tryhackme.com/room/introtodockerk8pdqk)
- [Docker documentation: Dockerfile reference](https://docs.docker.com/reference/dockerfile/)
- [Docker documentation: Compose](https://docs.docker.com/compose/)