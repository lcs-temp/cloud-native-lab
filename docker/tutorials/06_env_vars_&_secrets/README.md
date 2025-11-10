## 🧩 **Topic 6: Environment Variables & Secrets**

---

## 🧠 **TUTORIAL**

### 🔍 1. The Problem — Hardcoded Configs

If you write code like this inside your app or Dockerfile:

```python
DB_USER = "postgres"
DB_PASS = "supersecret"
```

or

```dockerfile
ENV DB_USER=postgres
ENV DB_PASS=supersecret
```

then you’re **leaking secrets**, and **can’t easily change configs** per environment (dev/test/prod).

---

### 🎯 2. The Solution — Environment Variables

Environment variables are **dynamic values** injected at runtime.
They allow your containers to be **configurable** without changing code or rebuilding images.

---

### 🧱 3. Ways to Use Environment Variables

#### **A. In Dockerfile**

```dockerfile
ENV APP_ENV=production
ENV DEBUG=False
```

Then, inside the container:

```bash
echo $APP_ENV
```

#### **B. In `docker run`**

```bash
docker run -e APP_ENV=dev -e DEBUG=True myimage
```

#### **C. In `docker-compose.yml`**

```yaml
services:
  web:
    image: myflaskapp
    environment:
      - APP_ENV=production
      - DEBUG=False
```

#### **D. From a `.env` file**

Compose automatically loads `.env` in the same folder as your `docker-compose.yml`.

**.env**

```env
APP_ENV=dev
DEBUG=True
```

Then reference them:

```yaml
services:
  web:
    image: myflaskapp
    environment:
      - APP_ENV=${APP_ENV}
      - DEBUG=${DEBUG}
```

---

### 🔐 4. Managing Secrets (Basics)

Environment variables are okay for **non-sensitive configs**.
For sensitive ones (like DB_PASSWORD, API_KEY), use:

* Docker **Secrets** (for Swarm or Compose v3+)
* External secret stores (AWS Secrets Manager, HashiCorp Vault, etc.)

Example (local Docker Secrets conceptually):

```bash
echo "supersecret" | docker secret create db_pass -
```

---

### 🧰 5. Useful Commands

| Purpose                           | Command                           |               |
| --------------------------------- | --------------------------------- | ------------- |
| Run container with env            | `docker run -e VAR=value image`   |               |
| Inspect env vars inside container | `docker inspect <container>       | grep -A5 Env` |
| View envs interactively           | `docker exec -it <container> env` |               |
| Compose up with `.env`            | `docker compose up`               |               |
| Override .env values              | `APP_ENV=prod docker compose up`  |               |

---

### 🧩 6. Recap

✅ Never hardcode credentials.
✅ Use `.env` or environment variables for configuration.
✅ Keep `.env` files out of Git (`.gitignore` them).
✅ Use secrets managers for sensitive info in production.
