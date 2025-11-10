# Docker Compose — Multi-Container Apps (Tutorial)

## Problem

Manually starting and wiring multiple containers (app, DB, cache, proxy) with many `docker run` commands is error-prone and tedious. Compose lets you describe an entire stack in a single YAML file and start/stop it with one command.

---

## What Compose provides (high level)

* A declarative `docker-compose.yml` describing services, networks, volumes.
* One command (`docker-compose up`) to create network(s), volumes and start containers.
* Built-in dependency ordering (`depends_on`) and easy logs (`docker-compose logs`).

---

## Basics of `docker-compose.yml`

Example `docker-compose.yml` for a Flask + PostgreSQL stack:

```yaml
version: "3.9"

services:
  web:
    build: .
    image: flask-postgres-demo:latest
    ports:
      - "5000:5000"
    depends_on:
      - db
    environment:
      - DATABASE_URL=postgresql://postgres:postgres@db:5432/todo
    networks:
      - appnet
    volumes:
      - webdata:/app/data

  db:
    image: postgres:15
    environment:
      - POSTGRES_DB=todo
      - POSTGRES_USER=postgres
      - POSTGRES_PASSWORD=postgres
    volumes:
      - dbdata:/var/lib/postgresql/data
    networks:
      - appnet

volumes:
  dbdata:
  webdata:

networks:
  appnet:
    driver: bridge
```

**Short explanations:**

* `version`: Compose file format version.
* `services.web`: description for your Flask app.
* `build: .` / `image`: either build from local Dockerfile or use an image.
* `ports`: maps host:container ports.
* `depends_on`: start `db` service before `web` (note: only ordering; doesn’t wait for DB readiness).
* `environment`: sets env vars inside container (use for DB connection string).
* `volumes`: persistent storage for DB and optional app data.
* `networks`: user-defined network for name-based DNS resolution between services.
* `volumes:` and `networks:` top-level blocks declare named volumes and networks.

---

## Typical workflow (commands + one-line explanation)

1. Build and start stack (foreground):

```bash
docker-compose up
```

**Explanation:** builds images (if needed) and starts all services; logs stream to terminal.

2. Start stack in background (detached):

```bash
docker-compose up -d
```

**Explanation:** runs services in detached mode and returns control to your shell.

3. See running compose services:

```bash
docker-compose ps
```

**Explanation:** lists containers created by the compose project.

4. View logs (all services):

```bash
docker-compose logs -f
```

**Explanation:** tails logs from all services; `-f` follows updates.

5. Tail logs for a single service:

```bash
docker-compose logs -f web
```

**Explanation:** shows logs only for the `web` service.

6. Stop and remove containers, networks, volumes declared in compose:

```bash
docker-compose down -v
```

**Explanation:** stops containers and removes networks and named volumes (`-v`) to clean persistent data.

7. Recreate a single service:

```bash
docker-compose up -d --no-deps --build web
```

**Explanation:** rebuilds and restarts `web` without affecting `db` (`--no-deps`).

---

## Notes on service ordering and healthchecks

* `depends_on` controls start order, but does **not** wait for a service to be “ready” (only for container to start).
* Use `healthcheck` in the `db` service and `depends_on.condition: service_healthy` (Compose v3.9+ supports `condition`) or make the app retry DB connection on startup to ensure readiness.

Example `healthcheck` snippet:

```yaml
db:
  image: postgres:15
  healthcheck:
    test: ["CMD-SHELL", "pg_isready -U postgres"]
    interval: 5s
    timeout: 2s
    retries: 10
```

**Explanation:** Compose will query the container health; apps can wait until `db` is healthy.

---

## Compose tips and best practices

* Put `env_file` or `.env` for sensitive or environment-specific variables and **avoid** hardcoding secrets.
* Use named volumes for DB persistence so data survives `docker-compose up/down`.
* Use a `Dockerfile` for the `web` service and a minimal `.dockerignore` to keep build context small.
* For production use, consider orchestration (Kubernetes/Swarm) — Compose is primarily for local dev and simple stacks.
