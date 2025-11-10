# Building Your First Docker Image – Flask Hello World

## Problem

You have a small Flask app, but you want others to run it without needing to install Python or dependencies manually.
Docker solves this by packaging everything (code, dependencies, runtime) into a single image.

---

## Step 1: Create the Flask App

Create a file named `app.py`:

```python
from flask import Flask
app = Flask(__name__)

@app.route('/')
def hello():
    return "Hello, Docker!"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
```

**Explanation:**
A simple Flask web app that responds with “Hello, Docker!” when accessed on port 5000.

---

## Step 2: Create `requirements.txt`

```text
flask
```

**Explanation:**
This tells Docker what dependencies to install (in this case, Flask).

---

## Step 3: Create the Dockerfile

```dockerfile
# Start from the official Python base image
FROM python:3.12-slim

# Set working directory inside the container
WORKDIR /app

# Copy all project files into the container
COPY . /app

# Install dependencies from requirements.txt
RUN pip install -r requirements.txt

# Expose the Flask port
EXPOSE 5000

# Define the command to run the Flask app
CMD ["python", "app.py"]
```

**Explanation:**
Each instruction forms a **layer** in the image.
This Dockerfile defines how to build a self-contained Flask app image.

---

## Step 4: Build the Docker Image

```bash
docker build -t flask-hello .
```

**Explanation:**
Builds a new image named `flask-hello` from the Dockerfile in the current directory.

---

## Step 5: Run the Container

```bash
docker run -p 5000:5000 flask-hello
```

**Explanation:**
Runs the container and maps port 5000 on your machine to port 5000 inside the container.

Now open your browser and visit:

```
http://localhost:5000
```

You should see:

```
Hello, Docker!
```

---

## Step 6: Stop and Restart the Container

To stop:

```bash
docker ps
docker stop <container_id>
```

**Explanation:**
Lists running containers, then stops the one matching the ID.

To restart:

```bash
docker start <container_id>
```

**Explanation:**
Starts the same container again without rebuilding or rerunning it.

---

## Step 7: Push Image to Docker Hub (Optional)

```bash
docker tag flask-hello <your_dockerhub_username>/flask-hello
docker push <your_dockerhub_username>/flask-hello
```

**Explanation:**
Tags your image with your Docker Hub name and uploads it to the public registry for others to use.

---

## Summary

| Concept     | Description                         |
| ----------- | ----------------------------------- |
| **FROM**    | Defines base image                  |
| **WORKDIR** | Sets working directory in container |
| **COPY**    | Copies local files into container   |
| **RUN**     | Executes commands during build      |
| **EXPOSE**  | Documents which port app listens on |
| **CMD**     | Runs when container starts          |
