## 🧩 Project Overview

We’ll create:

1. A **custom Docker network** for communication
2. A **Redis container** (acts as database)
3. A **Flask container** that connects to Redis
4. Verify the counter increments and persists

---

## **1. Create the Flask App**

Create a file called `app.py`:

```python
from flask import Flask
import redis

app = Flask(__name__)
r = redis.Redis(host='redis', port=6379, decode_responses=True)

@app.route('/')
def hello():
    count = r.incr('hits')
    return f'Hello! This page has been visited {count} times.'

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=5000)
```

**Explanation:**

* Connects to Redis via hostname `redis` (we’ll create this container).
* Each visit increments the counter key `hits`.

---

## **2. Create a Dockerfile**

Create `Dockerfile`:

```Dockerfile
FROM python:3.9-slim

WORKDIR /app
COPY app.py .
RUN pip install flask redis

EXPOSE 5000
CMD ["python", "app.py"]
```

**Explanation:**

* Uses a lightweight Python base image.
* Installs `flask` and `redis` Python clients.
* Exposes port `5000` for access.

---

## **3. Build the Flask Image**

```bash
docker build -t flask-redis-app .
```

**Meaning:** Builds a new image with tag `flask-redis-app` using current directory as context.

---

## **4. Create a Custom Network**

```bash
docker network create flasknet
```

**Meaning:** Creates a user-defined bridge network that supports container name-based DNS.

---

## **5. Run Redis Container**

```bash
docker run -d --name redis --network flasknet redis
```

**Meaning:**

* Launches Redis container.
* Joins it to `flasknet` so Flask can find it by name `redis`.

---

## **6. Run Flask Container**

```bash
docker run -d --name flask-app --network flasknet -p 5000:5000 flask-redis-app
```

**Meaning:**

* Runs Flask app on same network (`flasknet`).
* Publishes port 5000 to host for browser access.

---

## **7. Verify**

Open your browser or run:

```bash
curl http://localhost:5000
```

**Output Example:**

```
Hello! This page has been visited 1 times.
```

Refresh or run again:

```
Hello! This page has been visited 2 times.
```

The count increases each time because Redis keeps track of visits.

---

## **8. Cleanup**

```bash
docker rm -f flask-app redis
docker network rm flasknet
```

---

## ✅ **Result**

You now have a working two-container microservice setup:

* **Flask app** handles requests.
* **Redis** stores persistent counter data.
* Both communicate securely via a **custom Docker network** using **DNS names**.