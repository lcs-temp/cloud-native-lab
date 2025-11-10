Perfect — let’s build the **“Persistent To-Do API”** step by step.
This is where we combine Flask + SQLite + Docker volumes to demonstrate persistence.
# 💻 Mini Project: Persistent To-Do API

We’ll build a simple Flask API that:

* Lets you add and list To-Do items (stored in SQLite DB).
* Persists data even after the container restarts — thanks to a mounted volume.

---

## Step 1: Create Project Files

In your sandbox, create a project folder:

```bash
mkdir todo-api && cd todo-api
```

Then create three files:

```
todo-api/
├── app.py
├── requirements.txt
└── Dockerfile
```

---

### `app.py`

```python
from flask import Flask, request, jsonify
import sqlite3
import os

app = Flask(__name__)
DB_PATH = '/app/data/todo.db'  # database inside /app/data (mounted volume)

def init_db():
    os.makedirs('/app/data', exist_ok=True)
    conn = sqlite3.connect(DB_PATH)
    c = conn.cursor()
    c.execute('CREATE TABLE IF NOT EXISTS todos (id INTEGER PRIMARY KEY AUTOINCREMENT, task TEXT)')
    conn.commit()
    conn.close()

@app.route('/add', methods=['POST'])
def add_todo():
    task = request.json.get('task')
    conn = sqlite3.connect(DB_PATH)
    c = conn.cursor()
    c.execute('INSERT INTO todos (task) VALUES (?)', (task,))
    conn.commit()
    conn.close()
    return jsonify({'message': 'Task added'}), 201

@app.route('/list', methods=['GET'])
def list_todos():
    conn = sqlite3.connect(DB_PATH)
    c = conn.cursor()
    c.execute('SELECT * FROM todos')
    rows = c.fetchall()
    conn.close()
    return jsonify([{'id': r[0], 'task': r[1]} for r in rows])

if __name__ == '__main__':
    init_db()
    app.run(host='0.0.0.0', port=5000)
```

**Explanation:**

* Creates a `/app/data` directory for DB.
* Initializes `todo.db` if not present.
* Provides `/add` (POST) and `/list` (GET) endpoints.

---

### `requirements.txt`

```
Flask==3.0.3
```

**Explanation:**
Flask dependency — installed inside container during build.

---

### `Dockerfile`

```dockerfile
FROM python:3.9-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python", "app.py"]
```

**Explanation:**

* Uses a small Python base image.
* Installs dependencies.
* Runs the Flask app.

---

## Step 2: Build and Run Without Persistence (See the Problem)

Build the image:

```bash
docker build -t todo-api .
```

Run container:

```bash
docker run -d -p 5000:5000 --name todo-test todo-api
```

Add a task:

```bash
curl -X POST -H "Content-Type: application/json" -d '{"task": "Buy milk"}' http://localhost:5000/add
```

List tasks:

```bash
curl http://localhost:5000/list
```

Now stop and remove the container:

```bash
docker rm -f todo-test
```

Run it again (fresh):

```bash
docker run -d -p 5000:5000 --name todo-test todo-api
curl http://localhost:5000/list
```

**Result:**
The data is gone. The SQLite file was stored inside the old container.

---

## Step 3: Solve It — Add Persistence with a Volume

Run the container again but **mount a volume**:

```bash
docker run -d -p 5000:5000 --name todo-persist -v todo_data:/app/data todo-api
```

Add a task:

```bash
curl -X POST -H "Content-Type: application/json" -d '{"task": "Read a book"}' http://localhost:5000/add
```

List tasks:

```bash
curl http://localhost:5000/list
```

Now restart the container:

```bash
docker rm -f todo-persist
docker run -d -p 5000:5000 --name todo-persist -v todo_data:/app/data todo-api
```

List again:

```bash
curl http://localhost:5000/list
```

**Result:**
Your data persists! The SQLite DB survived because it’s in a volume.

---

## Step 4: Explore the Volume

```bash
docker volume ls
docker volume inspect todo_data
```

**Explanation:**
You’ll see Docker created a persistent folder on the host storing your database file.

---

## Step 5: (Optional) Using a Bind Mount Instead

You can also use a host folder for visibility:

```bash
mkdir data
docker run -d -p 5000:5000 --name todo-bind -v $(pwd)/data:/app/data todo-api
```

Now check your local folder — `data/todo.db` will appear there.

---

## Step 6: Clean Up

```bash
docker rm -f todo-persist todo-bind
docker volume rm todo_data
```

---

## Summary

| Concept          | Description                                           |
| ---------------- | ----------------------------------------------------- |
| **Problem**      | Data in container was ephemeral                       |
| **Fix**          | Mount `/app/data` as a Docker volume                  |
| **Result**       | SQLite DB persisted after restart                     |
| **Key commands** | `docker run -v`, `docker volume ls`, `docker inspect` |
