# Docker Networking Basics

Containers are isolated environments, but they still need to **talk to each other** or the outside world.
Docker networking lets you control **how containers communicate**.

---

## 1. Default Networks

When Docker is installed, it creates some default networks:

```bash
docker network ls
```

> Lists all existing Docker networks (`bridge`, `host`, `none`, etc.).

You’ll usually see:

```
NETWORK ID     NAME      DRIVER    SCOPE
abc123         bridge    bridge    local
def456         host      host      local
ghi789         none      null      local
```

### `bridge`

* Default network for containers.
* Containers can reach each other using their **container name** if on the same bridge network.
* Example: `docker run -d --name web nginx`

### `host`

* Shares the host’s network stack (no isolation).
* Useful when you want direct access to host ports or need max performance.
* Example: `docker run --network host nginx`

### `none`

* No networking at all. Fully isolated.
* Example: `docker run --network none alpine ping 8.8.8.8` (will fail)

---

## 2. Creating a Custom Bridge Network

Instead of using the default `bridge`, you can create your own:

```bash
docker network create my-net
```

> Creates a user-defined bridge network named `my-net`.

Inspect the network:

```bash
docker network inspect my-net
```

> Shows configuration details, connected containers, and IP ranges.

Run two containers on it:

```bash
docker run -d --name redis --network my-net redis
docker run -it --name test --network my-net alpine sh
```

> Both are attached to `my-net`, so they can communicate.

Inside `test` container:

```bash
ping redis
```

> Confirms that the `alpine` container can resolve `redis` by name.

---

## 3. Connecting Existing Containers to a Network

You can attach an existing container to another network:

```bash
docker network connect my-net existing-container
```

> Connects a running container to `my-net`.

To detach:

```bash
docker network disconnect my-net existing-container
```

> Removes it from that network.

---

## 4. Inspecting Container Network Details

```bash
docker inspect container-name
```

> Shows IP addresses and network settings for a container.

Example (trimmed):

```json
"Networks": {
    "my-net": {
        "IPAddress": "172.18.0.3"
    }
}
```

---

## 5. Common Troubleshooting Commands

```bash
docker exec -it container-name ping other-container
```

> Test connectivity between containers.

```bash
docker network prune
```

> Cleans up unused networks.

---

## Summary

| Mode          | Isolation | Use Case                           |
| ------------- | --------- | ---------------------------------- |
| bridge        | Medium    | Default; app-to-app comms          |
| host          | Low       | Performance or host-level access   |
| none          | High      | Full isolation                     |
| custom bridge | Medium    | Named networking for microservices |
