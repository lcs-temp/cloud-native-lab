# 📦 Docker Volumes and Data Persistence

## Problem

By default, when a Docker container is stopped or removed, all data created inside it disappears.
For example — if your app writes to a file or database inside the container, that data is **lost** when the container restarts.

To fix this, Docker provides **volumes** and **bind mounts** for **persistent storage**.

---

## Understanding Container Filesystems

When a container runs:

* It gets its own **layered filesystem** (read-only image + writable container layer).
* The writable layer disappears when the container is removed.
* That’s why your changes don’t persist.

**Goal:** Move important data outside the container — to the host machine — using **volumes** or **bind mounts**.

---

## Option 1: Named Volumes

Named volumes are managed by Docker. They live in Docker’s storage area (usually `/var/lib/docker/volumes/`).

### Create a Volume

```bash
docker volume create mydata
```

**Explanation:**
Creates a persistent volume named `mydata` that Docker manages.

### Use the Volume in a Container

```bash
docker run -d -v mydata:/data --name volume-demo busybox sleep 3600
```

**Explanation:**
Runs a container that mounts the `mydata` volume at `/data` inside the container.

### Inspect the Volume

```bash
docker volume inspect mydata
```

**Explanation:**
Shows where Docker has stored the volume data on the host.

### Remove a Volume

```bash
docker volume rm mydata
```

**Explanation:**
Deletes a volume (only works when it’s not in use).

---

## Option 2: Bind Mounts

Bind mounts map a specific directory from your **host machine** into the container.

### Example:

```bash
docker run -v $(pwd)/appdata:/data busybox ls /data
```

**Explanation:**
Mounts your local folder `./appdata` into the container’s `/data` directory.
Anything the container writes to `/data` appears on your host in `./appdata`.

---

## Option 3: Anonymous Volumes

```bash
docker run -v /data busybox
```

**Explanation:**
Creates a new unnamed volume that Docker tracks automatically.
Useful for temporary data, but not ideal for long-term persistence.

---

## Copying Data Between Host and Container

```bash
docker cp container_name:/data ./backup
```

**Explanation:**
Copies files from inside the container to your local system.

```bash
docker cp ./restore container_name:/data
```

**Explanation:**
Copies files from your local machine into the container.

---

## Inspecting Container Mounts

```bash
docker inspect container_name
```

**Explanation:**
Displays detailed container information — including which volumes or mounts are attached.

---

## Summary

| Concept              | Description              | Example                       |
| -------------------- | ------------------------ | ----------------------------- |
| **Named Volume**     | Docker-managed storage   | `-v myvol:/data`              |
| **Bind Mount**       | Maps host directory      | `-v $(pwd)/data:/data`        |
| **Anonymous Volume** | Temporary, auto-named    | `-v /data`                    |
| **Inspect Volume**   | Check volume details     | `docker volume inspect myvol` |
| **Persistence**      | Keeps data after restart | Mount host or named volume    |

---

## Quick Recap

* Containers are **ephemeral** — data disappears when removed.
* Use **volumes** or **bind mounts** to persist data.
* You can inspect, back up, and reuse volumes easily.
* This is essential for databases, logs, and uploads.
