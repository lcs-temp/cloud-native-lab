# 🐳 Topic 8: Registries & Automation

## 🧩 Problem

- You lose your Docker images after a sandbox or VM reset.
- You want to **rebuild everything automatically** instead of doing manual `docker build` each time.

---

## 🎯 Learning Goals

By the end of this topic, you’ll be able to:

- Push and pull images to **Docker Hub** (or any registry)
- Automate image rebuilds using a **bash script** or **Makefile**
- Store your `Dockerfile` and `docker-compose.yml` in **GitHub**
- Recreate the whole environment with **a single command**

---

## ⚙️ Key Commands

| Action | Command |
|--------|----------|
| Login to Docker Hub | `docker login` |
| Tag image for Docker Hub | `docker tag local_image username/repo:tag` |
| Push image | `docker push username/repo:tag` |
| Pull image | `docker pull username/repo:tag` |

---

## 🧱 Step-by-Step Tutorial

### 1. 🪪 Log in to Docker Hub
```bash
docker login

Enter your **Docker Hub username** and **access token/password**.

---

### 2. 🏷️ Tag your local image

Assume you built an image called `flask-fat` or `flask-slim`.

```bash
docker tag flask-slim lakshitsagar/flask-slim:latest
```

---

### 3. ☁️ Push it to Docker Hub

```bash
docker push lakshitsagar/flask-slim:latest
```

Check it on [https://hub.docker.com/repositories](https://hub.docker.com/repositories)

---

### 4. 📦 Pull image anytime

After a sandbox reset or on a new machine:

```bash
docker pull lakshitsagar/flask-slim:latest
docker run -p 5000:5000 lakshitsagar/flask-slim
```
