## 🧩 **Topic 7: Optimizing & Debugging Containers — Tutorial**

### 🎯 **Learning Goals**

By the end of this topic, you should understand how to:

* Optimize Docker images using **multi-stage builds**.
* Debug containers using tools like `docker logs`, `docker exec`, and `docker inspect`.
* Analyze and clean up image layers to reduce disk usage.

---

## 🧱 **1. Why Optimization Matters**

Docker images can easily bloat with unnecessary layers, build dependencies, or caches.
Optimizing helps you:

* Reduce **image size** → faster build and deployment.
* Improve **security** → fewer attack surfaces.
* Simplify **CI/CD pipelines**.

---

## ⚙️ **2. Multi-Stage Builds**

Multi-stage builds let you use multiple `FROM` instructions in a Dockerfile — each defining a *stage*.
You can build and compile in one stage (builder), then copy only what’s needed into a smaller runtime image.

### 🔧 **Example**

#### ❌ Before (Single Stage)

```dockerfile
FROM python:3.9
WORKDIR /app
COPY . .
RUN pip install -r requirements.txt
CMD ["python", "app.py"]
```

**Problem:**

* Includes build dependencies, caches, and dev tools → large image (~1 GB+).

#### ✅ After (Multi-Stage)

```dockerfile
# Stage 1: Build dependencies
FROM python:3.9 AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user -r requirements.txt

# Stage 2: Final image
FROM python:3.9-slim
WORKDIR /app
COPY --from=builder /root/.local /root/.local
COPY . .
ENV PATH=/root/.local/bin:$PATH
CMD ["python", "app.py"]
```

**Benefits:**

* Only necessary runtime files are kept.
* Image size drastically reduced (~300–400 MB).

---

## 🔍 **3. Inspecting Image Layers**

You can explore how each Dockerfile instruction adds a layer.

### Commands

```bash
# View image layer history
docker history <image_name>

# Example
docker history python:3.9-slim
```

**What it shows:**

* Each instruction (COPY, RUN, ENV, etc.)
* Size added by each layer

This helps identify heavy layers (like `RUN apt install`).

---

## 🧰 **4. Debugging Containers**

When a container misbehaves or crashes, use these tools:

| Command                          | Description                                   |
| -------------------------------- | --------------------------------------------- |
| `docker logs <container>`        | View container stdout/stderr                  |
| `docker exec -it <container> sh` | Enter container shell                         |
| `docker inspect <container>`     | Get detailed metadata (env, mounts, networks) |
| `docker ps -a`                   | List all containers (even stopped)            |

### Example

```bash
# Check logs of a running container
docker logs my-flask-app

# Jump inside a container to debug
docker exec -it my-flask-app sh

# View environment variables or networking info
docker inspect my-flask-app
```

---

## 🧹 **5. Cleaning Up Unused Resources**

Over time, unused containers, images, and volumes accumulate — taking up space.

### Commands

```bash
# Show Docker disk usage
docker system df

# Remove stopped containers, unused networks, dangling images
docker system prune

# Remove everything (use cautiously)
docker system prune -a
```

---

## 📦 **6. Measuring Optimization**

You can compare image sizes and build times before and after optimization:

```bash
docker images
docker system df
```

---

## 🧭 **7. Summary**

| Concept           | Command/Technique                     | Benefit                    |
| ----------------- | ------------------------------------- | -------------------------- |
| Multi-stage build | `FROM ... AS builder` + `COPY --from` | Smaller, cleaner images    |
| Logs inspection   | `docker logs`                         | Debug runtime issues       |
| Interactive debug | `docker exec -it`                     | Investigate live container |
| Image analysis    | `docker history`                      | Identify large layers      |
| Cleanup           | `docker system prune`                 | Reclaim disk space         |

