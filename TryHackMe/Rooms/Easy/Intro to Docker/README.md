# Intro to Docker

## Room objective
This completed practical room introduces Docker images and containers, the commands used to inspect and run them, and the role of registries, ports, and persistent storage.

## Command workflow
1. **Check the Docker environment.** Use `docker version` and `docker info` to understand client/daemon availability and runtime configuration.
2. **Find and pull an image.** Use the room's registry/image instructions. Prefer explicit tags and trusted sources; `latest` can change over time.
3. **Inspect before running.** Use `docker image inspect IMAGE` to review metadata and understand the image's exposed ports, environment, and command.
4. **Start a container.** Use `docker run` with a clear name and only the required options. Port publishing uses host-to-container mapping; verify which interface is exposed and avoid publishing a service broadly unless the lab asks.
5. **Observe and interact.** Use `docker ps`, `docker logs NAME`, and `docker exec -it NAME sh` to inspect a running container. Understand that exec starts a process inside the existing container.
6. **Manage lifecycle.** Stop and remove only the room's container. Distinguish a stopped container from a deleted container and understand that ephemeral filesystem changes may be lost.
7. **Review persistence.** A volume or bind mount stores data outside the container layer. Check mount paths before writing or deleting files.

## Security notes
Run containers as non-root where possible, minimize capabilities, avoid mounting sensitive host paths, and pin trusted images. Containers share the host kernel; Docker access itself can confer powerful host control.

## Useful command checks
Use `docker image ls` to inspect local images, `docker ps -a` for containers, `docker inspect NAME` for ports and mounts, and `docker logs NAME` for application output. When running a lab container, review its image and port mapping before starting it. A mapping like host port to container port can expose the service beyond the container; check the bound host interface. Use `docker stop` before removal, and inspect mounts before deleting anything because persistent data may live outside the container layer.

## Practical analysis workflow

Reproduce each task in a small script or console expression and inspect both the value and its type. Trace input through the relevant statements, noting where coercion, scope, control flow, or a function call changes the result. For debugging, reduce the example to the smallest failing case, add a print or debugger breakpoint, and rerun it.

When you write a fix, explain the underlying rule instead of only recording the final output. Test a normal input, a boundary value, and an invalid input. Keep secrets and environment-specific paths out of committed examples, and make sure snippets are clearly marked as illustrative when the room's exact answer depends on its provided files.
