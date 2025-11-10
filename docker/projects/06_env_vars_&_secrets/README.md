# 🧩 **Project: Configurable Flask App (Environment Variables & Secrets)**

### 📘 **Topic 6: Environment Variables & Secrets**

---

## 🔍 **Problem**

Hardcoding credentials and environment-specific values (like DB names, passwords, or app modes) in Dockerfiles or code is a **bad practice**.
We need a cleaner way to configure our app per environment (dev/test/prod).

---

## 🎯 **Learning Goals**

* Use `ENV` in Dockerfile.
* Pass environment variables via:

  * `docker run -e`
  * `.env` files in Compose
* Manage secrets securely and avoid hardcoding credentials.

---

## ⚙️ **Key Commands**

| Purpose                      | Command                             |
| ---------------------------- | ----------------------------------- |
| Run container with env vars  | `docker run -e VAR=value image`     |
| Check env inside container   | `docker exec -it <container> env`   |
| Use `.env` file with Compose | `docker compose --env-file .env up` |
| Inspect container config     | `docker inspect <container>`        |

---

## 🧱 **Project Overview**

We’ll create a **Flask + PostgreSQL** app where configuration (DB credentials, environment type, etc.) is read from environment variables and `.env` files.
The same app can run in **dev**, **test**, or **prod** mode by just switching `.env` values.

---

## 🗂️ **Project Structure**

```
configurable-flask-app/
│
├── app/
│   ├── app.py
│   ├── Dockerfile
│   └── requirements.txt
│
├── docker-compose.yml
└── .env
```

---

## 🧾 **1. .env File**

Create a `.env` file at the project root:

```bash
APP_ENV=development
DB_HOST=db
DB_NAME=tasksdb
DB_USER=user
DB_PASS=password
```

This file defines variables for both Flask and PostgreSQL.

---

## 🐍 **2. Flask Application (`app/app.py`)**

```python
from flask import Flask, request, jsonify
import psycopg2
import os

app = Flask(__name__)

DB_HOST = os.environ.get("DB_HOST")
DB_NAME = os.environ.get("DB_NAME")
DB_USER = os.environ.get("DB_USER")
DB_PASS = os.environ.get("DB_PASS")
APP_ENV = os.environ.get("APP_ENV", "development")

def get_connection():
    return psycopg2.connect(
        host=DB_HOST, database=DB_NAME, user=DB_USER, password=DB_PASS
    )

@app.route("/")
def home():
    return jsonify({"environment": APP_ENV})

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
    # Auto-create table if missing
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

---

## 🧰 **3. Flask Dockerfile (`app/Dockerfile`)**

```dockerfile
FROM python:3.9-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .

EXPOSE 5000
CMD ["python", "app.py"]
```

---

## 📦 **4. Requirements (`app/requirements.txt`)**

```
flask
psycopg2-binary
```

---

## ⚙️ **5. Docker Compose (`docker-compose.yml`)**

```yaml
version: "3.8"

services:
  db:
    image: postgres:15
    environment:
      POSTGRES_USER: ${DB_USER}
      POSTGRES_PASSWORD: ${DB_PASS}
      POSTGRES_DB: ${DB_NAME}
    volumes:
      - db_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USER}"]
      interval: 5s
      retries: 5

  web:
    build: ./app
    ports:
      - "5000:5000"
    environment:
      - APP_ENV=${APP_ENV}
      - DB_HOST=${DB_HOST}
      - DB_NAME=${DB_NAME}
      - DB_USER=${DB_USER}
      - DB_PASS=${DB_PASS}
    depends_on:
      db:
        condition: service_healthy

volumes:
  db_data:
```

---

## 🚀 **6. Build & Run**

```bash
docker compose up -d --build
```

Once both containers are up and healthy:

```bash
docker ps
```

You should see both the `web` and `db` containers running.

---

## 🧪 **7. Test the API**

Check current environment:

```bash
curl http://localhost:5000/
```

Expected:

```json
{"environment": "development"}
```

Add a new task:

```bash
curl -X POST -H "Content-Type: application/json" \
     -d '{"task":"Configurable app works!"}' \
     http://localhost:5000/tasks
```

Get all tasks:

```bash
curl http://localhost:5000/tasks
```

Output:

```json
[[1, "Configurable app works!"]]
```

---

## 🔄 **8. Switch Environments**

To simulate a different environment (e.g. production):

```bash
# Edit .env
APP_ENV=production
```

Then restart:

```bash
docker compose down
docker compose up -d --build
```

Visit again:

```bash
curl http://localhost:5000/
# {"environment": "production"}
```

---

## 🧹 **9. Cleanup**

```bash
docker compose down -v
```

---

## 🧠 **Concept Recap**

| Concept             | Description                                                                              |
| ------------------- | ---------------------------------------------------------------------------------------- |
| `.env` file         | Holds environment values securely, easy to switch                                        |
| `${VAR}` syntax     | Injects environment variables into Compose YAML                                          |
| `ENV` in Dockerfile | Sets default environment vars inside image                                               |
| Secrets             | Should be mounted from external sources in production (AWS Secrets Manager, Vault, etc.) |