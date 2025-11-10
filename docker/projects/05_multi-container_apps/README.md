# Mini Project 1 — Flask + PostgreSQL Compose Stack

## Goal

Run a Flask API and a PostgreSQL database together using Docker Compose. One command brings the whole stack up; the DB data persists across restarts.

---

## Folder layout (expected)

```
compose-flask-postgres/
├── app/
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
└── docker-compose.yml
```

---

## Files (examples)

**app/app.py**

```python
from flask import Flask, request, jsonify
import psycopg2
import os

app = Flask(__name__)

DB_HOST = os.environ.get("DB_HOST", "db")
DB_NAME = os.environ.get("DB_NAME", "tasks")
DB_USER = os.environ.get("DB_USER", "user")
DB_PASS = os.environ.get("DB_PASS", "pass")

def get_connection():
    return psycopg2.connect(
        host=DB_HOST, database=DB_NAME, user=DB_USER, password=DB_PASS
    )

@app.route("/tasks", methods=["GET"])
def get_tasks():
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("SELECT * FROM tasks;")
    rows = cur.fetchall()
    cur.close()
    conn.close()
    return jsonify(rows)

@app.route("/tasks", methods=["POST"])
def add_task():
    data = request.get_json()
    task = data.get("task")
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("INSERT INTO tasks (description) VALUES (%s);", (task,))
    conn.commit()
    cur.close()
    conn.close()
    return jsonify({"status": "Task added"}), 201

if __name__ == "__main__":
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("""
        CREATE TABLE IF NOT EXISTS tasks (
            id SERIAL PRIMARY KEY,
            description TEXT NOT NULL
        );
    """)
    conn.commit()
    cur.close()
    conn.close()
    app.run(host="0.0.0.0", port=5000)
```

**app/requirements.txt**

```
flask
psycopg2-binary
```

**app/Dockerfile**

```dockerfile
FROM python:3.9-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python", "app.py"]
```

**docker-compose.yml**

```yaml
services:
  db:
    image: postgres:15
    environment:
      POSTGRES_USER: user
      POSTGRES_PASSWORD: pass
      POSTGRES_DB: tasks
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U user"]
      interval: 5s
      retries: 10
    volumes:
      - db_data:/var/lib/postgresql/data
    networks:
      - appnet

  web:
    build: ./app
    command: python app.py
    ports:
      - "5000:5000"
    depends_on:
      db:
        condition: service_healthy
    environment:
      DB_HOST: db
      DB_NAME: tasks
      DB_USER: user
      DB_PASS: pass
    networks:
      - appnet

volumes:
  db_data:

networks:
  appnet:
```

---

## Run the stack

1. Start the stack (build images and create resources):

```bash
docker compose up -d --build
```

**Explanation:** builds images (if needed) and starts services in detached mode.

2. Confirm services are running:

```bash
docker compose ps
```

**Explanation:** lists containers created by this compose project and their status.

3. Insert a record:

```bash
curl -X POST -H "Content-Type: application/json" \
  -d '{"task":"Write Docker tutorial"}' \
  http://localhost:5000/tasks
```

**Explanation:** posts a JSON task to the Flask API; Flask writes it to Postgres.

4. Read records:

```bash
curl http://localhost:5000/tasks
```

**Explanation:** returns the list of stored tasks from the database.

---

## Verify persistence

1. Tear down (stops containers and removes networks, but keeps named volumes unless `-v` used):

```bash
docker compose down
```

**Explanation:** stops containers and removes containers/networks created by compose.

2. Bring the stack up again:

```bash
docker compose up -d
```

**Explanation:** starts containers; database volume `db_data` preserves data across runs.

3. Verify tasks still exist:

```bash
curl http://localhost:5000/tasks
```

**Explanation:** confirms the DB data persisted.

---

## Teardown (full clean)

To remove containers, network and volumes:

```bash
docker compose down -v
```

**Explanation:** `-v` removes named volumes (DB data) as well.

---

## Troubleshooting

* Check logs for a service:

```bash
docker compose logs web
docker compose logs db
```

**Explanation:** shows aggregated logs for the named service.

* Inspect a single container status and recent exit code:

```bash
docker ps -a
docker logs <container_name>
```

* Common issues:

  * `psycopg2.OperationalError: connection refused` → DB not ready; ensure `depends_on` + healthcheck or add wait/retry.
  * Authentication failures → ensure env vars for DB user/password/dbname match between `docker-compose.yml` and app.

---

# Mini Project 2 — Nginx Reverse Proxy for Flask

## Goal

Add an Nginx reverse proxy that listens on port 80 and forwards requests to the Flask `web` service (port 5000). Nginx and Flask run as separate services in the same Compose network.

---

## Folder layout (expected)

```
compose-flask-postgres/
├── app/
│   ├── app.py
│   ├── requirements.txt
│   └── Dockerfile
├── nginx/
│   └── nginx.conf
└── docker-compose.yml (updated)
```

---

## nginx/nginx.conf (example)

```nginx
events {}

http {
    upstream flask_app {
        server web:5000;
    }

    server {
        listen 80;

        location / {
            proxy_pass http://flask_app;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }
    }
}
```

**Explanation:** defines an upstream `flask_app` pointing to service `web` and proxies all requests to it.

---

## docker-compose.yml (updated excerpt)

Add the `nginx` service and ensure all services share the same network (example full file shown earlier in project 1; below is the nginx addition):

```yaml
  nginx:
    image: nginx:latest
    ports:
      - "80:80"
    volumes:
      - ./nginx/nginx.conf:/etc/nginx/nginx.conf:ro
    depends_on:
      - web
    networks:
      - appnet
```

**Explanation:** mounts local nginx config into container and exposes host port 80 to container port 80.

---

## Run the extended stack

1. Start everything (rebuild if needed):

```bash
docker compose up -d --build
```

**Explanation:** builds web image and starts db, web, nginx services.

2. Confirm all three services are running:

```bash
docker compose ps
```

**Explanation:** shows `db`, `web`, and `nginx` status lines.

3. Test proxy by posting via nginx:

```bash
curl -X POST -H "Content-Type: application/json" \
  -d '{"task":"Test via nginx"}' \
  http://localhost/tasks
```

**Explanation:** request hits Nginx on port 80, Nginx proxies it to Flask.

4. Read tasks via nginx:

```bash
curl http://localhost/tasks
```

**Explanation:** confirms Flask returned data through the proxy.

---

## Troubleshooting

* If Nginx container exits with `host not found in upstream "web:5000"`:

  * Ensure `nginx` is attached to the same network as `web` (add `networks: - appnet` under nginx).
  * Ensure `web` service name matches upstream entry `server web:5000;`.

* Inspect Nginx logs:

```bash
docker compose logs nginx
```

**Explanation:** shows Nginx startup errors and upstream resolution problems.

* If `curl http://localhost/tasks` connects to nothing:

  * Confirm `docker ps` shows nginx is up and port `0.0.0.0:80->80/tcp` is present.
  * Verify the nginx config path is correctly mounted: `./nginx/nginx.conf:/etc/nginx/nginx.conf:ro`.

* If nginx starts before `web` is available, `depends_on: - web` helps with ordering but does not wait for `web` health; ensure `web` starts successfully (logs) and exposes port 5000.

---

## Cleanup

Stop and remove everything:

```bash
docker compose down -v
```

**Explanation:** removes containers, network, and the DB volume.
