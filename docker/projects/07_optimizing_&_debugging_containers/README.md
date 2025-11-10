## **Mini Project 1 – Slim Flask Image**

### 🎯 Goal

Reduce a large Flask image to a smaller, production-friendly one using **multi-stage builds**.

---

### 🏗 Directory Structure

```
slim-flask/
│
├── app.py
├── requirements.txt
├── Dockerfile
└── Dockerfile.slim
```

---

### 📄 `app.py`

```python
from flask import Flask
app = Flask(__name__)

@app.route("/")
def home():
    return {"message": "Hello from Slim Flask!"}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
```

---

### 📄 `requirements.txt`

```
flask==2.3.3
```

---

### 🧱 `Dockerfile` (fat version)

```dockerfile
FROM python:3.9
WORKDIR /app
COPY . .
RUN pip install -r requirements.txt
CMD ["python", "app.py"]
```

Build and test it:

```bash
docker build -t flask-fat -f Dockerfile .
docker run -d -p 5000:5000 --name flask-fat flask-fat
```

Check size:

```bash
docker images | grep flask
```

Output example:

```
flask-fat   latest   1.18GB
```

---

### 🧱 `Dockerfile.slim` (multi-stage optimized)

```dockerfile
# Stage 1 – Builder
FROM python:3.9 AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user -r requirements.txt

# Stage 2 – Runtime
FROM python:3.9-slim
WORKDIR /app
COPY --from=builder /root/.local /root/.local
ENV PATH=/root/.local/bin:$PATH
COPY app.py .
EXPOSE 5000
CMD ["python", "app.py"]
```

Build and test again:

```bash
docker build -t flask-slim -f Dockerfile.slim .
docker run -d -p 5001:5000 --name flask-slim flask-slim
```

Check the optimized size:

```bash
docker images | grep flask
```

Example:

```
flask-slim   latest   380MB
```

🎉 You just reduced the image size by almost **70 %**!

---

### 🔍 Notes

* `--user` installs packages to `/root/.local`, copied later to the slim image.
* `python:3.9-slim` drops unnecessary OS tools and libraries.
* Copying only what’s needed keeps layers minimal.

---

## **Mini Project 2 – Debug Container Shell**

### 🎯 Goal

Attach to and debug a running container interactively.

---

### 🧱 Steps

1. Run a container in the background:

   ```bash
   docker run -d --name debugdemo flask-slim
   ```

2. List containers:

   ```bash
   docker ps
   ```

3. Inspect container details:

   ```bash
   docker inspect debugdemo
   ```

4. View logs:

   ```bash
   docker logs debugdemo
   ```

5. Attach a shell to debug inside:

   ```bash
   docker exec -it debugdemo sh
   ```

   Try commands inside:

   ```bash
   ls
   ps aux
   curl localhost:5000
   exit
   ```

6. Remove and clean up:

   ```bash
   docker stop debugdemo && docker rm debugdemo
   docker system df
   docker system prune -f
   ```

---

### 🧠 Key Takeaways

| Command                    | Purpose                                   |
| -------------------------- | ----------------------------------------- |
| `docker exec -it <ctr> sh` | Open shell for live debugging             |
| `docker logs <ctr>`        | Check runtime logs                        |
| `docker inspect <ctr>`     | View full metadata (env, mounts, network) |
| `docker history <image>`   | View each layer’s contribution            |
| `docker system df`         | Analyze disk usage                        |
| `docker system prune -f`   | Clean unused images/volumes               |