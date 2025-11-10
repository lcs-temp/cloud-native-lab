# Solving "It Works on My Machine" with Docker

In the previous exercise, our simple Flask app worked inside a local virtual environment but failed on other machines due to dependency mismatches and Python version issues.

This time, we use **Docker** to solve that problem — by packaging the app and its dependencies into a portable container that runs the same everywhere.

---

## Step 1: Prepare the Flask App

Create a simple Flask app:

```bash
echo "from flask import Flask
app = Flask(__name__)

@app.route('/')
def hello():
    return 'Hello from Docker!'

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)" > app.py
````

**Explanation:**
This creates a minimal Flask web app that listens on port `5000` and responds with “Hello from Docker!” when accessed.

Add a requirements file:

```bash
echo "Flask==2.3.2" > requirements.txt
```

**Explanation:**
This specifies Flask as a dependency so Docker can install it during the image build process.

---

## Step 2: Create a Dockerfile

```bash
cat > Dockerfile << 'EOF'
FROM python:3.11-slim        # Use a lightweight Python 3.11 image
WORKDIR /app                 # Set working directory inside the container
COPY requirements.txt .      # Copy requirements file into container
RUN pip install --no-cache-dir -r requirements.txt  # Install dependencies
COPY . .                     # Copy all local files into /app
EXPOSE 5000                  # Inform Docker that the app uses port 5000
CMD ["python", "app.py"]     # Command to run the Flask app
EOF
```

**Explanation:**
This Dockerfile defines how to build a consistent, portable environment for the Flask app — including dependencies, working directory, and startup command.

---

## Step 3: Build the Image

```bash
docker build -t flask-hello:v1 .
```

**Explanation:**
Builds a Docker image named `flask-hello` with version tag `v1` from the current directory (`.`).

---

## Step 4: Run the Container

```bash
docker run -d -p 5000:5000 flask-hello:v1
```

**Explanation:**
Runs the container in detached mode (`-d`), mapping host port 5000 to container port 5000, so you can access the app at `http://localhost:5000`.

Check running containers:

```bash
docker ps
```

**Explanation:**
Lists all currently running containers along with their ports and image names.

---

## Step 5: Test the Application

```bash
curl http://localhost:5000
```

**Explanation:**
Makes a request to the running container to confirm that the app responds correctly.

Expected output:

```
Hello from Docker!
```

At this point, your Flask app runs inside a container completely isolated from your system Python environment.

---

## Step 6: Stop and Clean Up

```bash
docker stop $(docker ps -q)
```

**Explanation:**
Stops all running containers.

```bash
docker rm $(docker ps -aq)
```

**Explanation:**
Removes all stopped containers to clean up your environment.

---

## Summary

| Problem                       | Solution                      |
| ----------------------------- | ----------------------------- |
| App worked only in local venv | Built a containerized version |
| Python version mismatch       | Used Python base image        |
| Dependency issues             | Installed via Dockerfile      |
| Inconsistent behavior         | Same container runs anywhere  |

---

With Docker, your app is self-contained and reproducible on any machine with the Docker engine installed — eliminating the “works on my machine” problem forever.
