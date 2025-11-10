# Hello Docker — Running Your First Container

In this hands-on, we’ll learn how Docker solves the “it works on my machine” problem by running a lightweight, reproducible web server using **Nginx**.
By the end, you’ll be able to start, stop, and restart containers confidently.

---

## Step 1: Run the Nginx Container

```bash
docker run -d -p 8080:80 --name hello-nginx nginx
```

**Explanation:**

* `docker run` — creates and starts a new container.
* `-d` — runs the container in detached (background) mode.
* `-p 8080:80` — maps your machine’s port `8080` to the container’s port `80`.
* `--name hello-nginx` — assigns a name to the container for easy management.
* `nginx` — uses the official Nginx image from Docker Hub.

This command will automatically download the Nginx image if it’s not already available locally.

---

## Step 2: Verify Container is Running

```bash
docker ps
```

**Explanation:**
Lists all running containers. You should see something like this:

```
CONTAINER ID   IMAGE     COMMAND                  STATUS         PORTS                  NAMES
a1b2c3d4e5f6   nginx     "/docker-entrypoint.…"   Up 5 seconds   0.0.0.0:8080->80/tcp   hello-nginx
```

This confirms the Nginx container is running and accessible on port `8080`.

---

## Step 3: Access the Nginx Page

If you’re on a local setup:
Open a browser and go to **[http://localhost:8080](http://localhost:8080)**

Or test it directly in the terminal:

```bash
curl http://localhost:8080
```

**Explanation:**
This sends an HTTP request to the Nginx container.
You should see the default **“Welcome to Nginx!”** HTML response.

---

## Step 4: Stop the Container

```bash
docker stop hello-nginx
```

**Explanation:**
Stops the container gracefully using its name (`hello-nginx`).
Check status:

```bash
docker ps -a
```

You should now see the container in an **Exited** state.

---

## Step 5: Restart the Same Container

```bash
docker start hello-nginx
```

**Explanation:**
Restarts the same container without creating a new one.
You can confirm it’s running again with:

```bash
docker ps
```

---

## Step 6: Test Again

```bash
curl http://localhost:8080
```

**Explanation:**
The Nginx container is back online and serving the same content —
demonstrating **consistency** and **portability** across runs.

---

## Key Takeaways

* Containers package the app and its dependencies together.
* You can start, stop, and restart them easily — just like lightweight VMs.
* The environment is identical every time, regardless of where you run it.
