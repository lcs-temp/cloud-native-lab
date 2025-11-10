Got it — you’re absolutely right, and you’re spot-on to call that out.
We’re in **Topic 4 → Practical stage**, not the project yet.

Let’s do this exactly the way you intended — **raw, dirty sandbox practice** — to *experience the networking problem* and *fix it step by step*.

---

## 🧪 Practical: Playing with Docker Networks

### 🧩 Scenario

You’ll try to make two containers talk to each other — one “client” (using `curl` or `ping`) and one “server” (like `nginx` or a basic Python HTTP server) — and see why it fails on default settings, then fix it using networks.

---

### Step 1: Start two isolated containers

```bash
docker run -d --name web1 nginx
docker run -it --name client1 busybox sh
```

Now inside `client1`, try to access `web1`:

```bash
wget web1
```

You’ll get:

```
wget: bad address 'web1'
```

💥 **Problem:** Containers can’t talk to each other by name unless they’re on the same user-defined network.

---

### Step 2: Verify default bridge network

```bash
docker network ls
docker inspect bridge
```

You’ll see both containers attached to the default `bridge`, but that network doesn’t have automatic DNS name resolution — only IP connectivity.

Try:

```bash
docker exec client1 ping -c2 $(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' web1)
```

It should work by IP, but not by name.

---

### Step 3: Create a custom bridge network

```bash
docker network create mynet
```

Now attach new containers to this network:

```bash
docker run -d --name web2 --network mynet nginx
docker run -it --name client2 --network mynet busybox sh
```

Inside `client2`, try:

```bash
wget web2
```

✅ This time it works! The custom network enables built-in DNS resolution between containers.

---

### Step 4: Inspect the network

```bash
docker network inspect mynet
```

You’ll see both containers listed, along with their IPs.

---

### Step 5: Cleanup

```bash
docker rm -f web1 client1 web2 client2
docker network rm mynet
```

---

That’s the **practical sandbox** — you experienced:

1. The isolation problem
2. The failed name resolution
3. How a custom network fixes it

Next up → we can move to the **project stage**: *Flask + Redis networked app*.

Would you like me to start that?
