$ mkdir -p configurable-flask-app/app/
$ cd configurable-flask-app/app/
$ vi app.py
$ vi app.py
$ vi config.py
$ vi requirements.txt
$ vi Dockerfile
$ 
$ cat app.py 
from flask import Flask, jsonify, request
import psycopg2
from config import DevelopmentConfig, TestingConfig, ProductionConfig
import os

env = os.getenv("APP_ENV", "development")

if env == "production":
    config = ProductionConfig()
elif env == "testing":
    config = TestingConfig()
else:
    config = DevelopmentConfig()

app = Flask(__name__)

def get_connection():
    return psycopg2.connect(
        host=config.DB_HOST,
        database=config.DB_NAME,
        user=config.DB_USER,
        password=config.DB_PASS,
    )

@app.route("/")
def index():
    return jsonify({"environment": config.ENV_NAME})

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
    app.run(host="0.0.0.0", port=5000)

$ cat config.py 
import os

class Config:
    DB_HOST = os.getenv("DB_HOST", "db")
    DB_NAME = os.getenv("DB_NAME", "tasks")
    DB_USER = os.getenv("DB_USER", "user")
    DB_PASS = os.getenv("DB_PASS", "password")
    ENV_NAME = os.getenv("APP_ENV", "development")

class DevelopmentConfig(Config):
    DEBUG = True

class TestingConfig(Config):
    TESTING = True

class ProductionConfig(Config):
    DEBUG = False

$ cat requirements.txt 
Flask
psycopg2-binary

$ cat Dockerfile 
FROM python:3.9-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .

EXPOSE 5000
CMD ["python", "app.py"]

$ 
$ ls -l
total 16
-rw-r--r-- 1 root root  145 Nov 10 10:07 Dockerfile
-rw-r--r-- 1 root root 1257 Nov 10 10:05 app.py
-rw-r--r-- 1 root root  403 Nov 10 10:06 config.py
-rw-r--r-- 1 root root   23 Nov 10 10:06 requirements.txt
$ cd .
$ 
$ cd ..
$ vi .env
$ 
$ vi docker-compose.yml
$ cat .env 
APP_ENV=development
DB_HOST=db
DB_NAME=tasks
DB_USER=user
DB_PASS=pass

$ cat docker-compose.yml 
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

$ 
$ docker compose up -d --build
WARN[0000] /root/configurable-flask-app/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 15/15
 ✔ db Pulled                                                                                                                                                                       10.3s 
   ✔ d7ecded7702a Pull complete                                                                                                                                                     3.0s 
   ✔ 8b09ea105972 Pull complete                                                                                                                                                     3.1s 
   ✔ 56b53d96dd0d Pull complete                                                                                                                                                     3.4s 
   ✔ 44b3051f3ad0 Pull complete                                                                                                                                                     3.5s 
   ✔ faad4e39e5e8 Pull complete                                                                                                                                                     4.1s 
   ✔ ffb2624038a2 Pull complete                                                                                                                                                     4.2s 
   ✔ 76ca22d683ce Pull complete                                                                                                                                                     4.2s 
   ✔ 9973b7cb7315 Pull complete                                                                                                                                                     4.3s 
   ✔ 51fc08ce70d7 Pull complete                                                                                                                                                     9.2s 
   ✔ 9af2c126bfa4 Pull complete                                                                                                                                                     9.2s 
   ✔ c770ce63d8d6 Pull complete                                                                                                                                                     9.3s 
   ✔ cac3bf1050ae Pull complete                                                                                                                                                     9.3s 
   ✔ c52915258089 Pull complete                                                                                                                                                     9.3s 
   ✔ d44c0223edf8 Pull complete                                                                                                                                                     9.3s 
[+] Building 42.2s (11/11) FINISHED                                                                                                                                       docker:default
 => [web internal] load build definition from Dockerfile                                                                                                                            0.0s
 => => transferring dockerfile: 184B                                                                                                                                                0.0s
 => [web internal] load metadata for docker.io/library/python:3.9-slim                                                                                                             30.4s
 => [web internal] load .dockerignore                                                                                                                                               0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [web 1/5] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                        4.7s
 => => resolve docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                            0.0s
 => => sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b 10.36kB / 10.36kB                                                                                    0.0s
 => => sha256:dad5b29e3506c35e0fd222736f4d4ef25d21b219acdd73f7bb41d59996ca8e0d 1.74kB / 1.74kB                                                                                      0.0s
 => => sha256:085da638e1b8a449514c3fda83ff50a3bffae4418b050cfacd87e5722071f497 5.40kB / 5.40kB                                                                                      0.0s
 => => sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d 29.78MB / 29.78MB                                                                                    0.4s
 => => sha256:b3ec39b36ae8c03a3e09854de4ec4aa08381dfed84a9daa075048c2e3df3881d 1.29MB / 1.29MB                                                                                      0.1s
 => => sha256:fc74430849022d13b0d44b8969a953f842f59c6e9d1a0c2c83d710affa286c08 13.88MB / 13.88MB                                                                                    0.3s
 => => sha256:ea56f685404adf81680322f152d2cfec62115b30dda481c2c450078315beb508 251B / 251B                                                                                          0.1s
 => => extracting sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d                                                                                           2.1s
 => => extracting sha256:b3ec39b36ae8c03a3e09854de4ec4aa08381dfed84a9daa075048c2e3df3881d                                                                                           0.2s
 => => extracting sha256:fc74430849022d13b0d44b8969a953f842f59c6e9d1a0c2c83d710affa286c08                                                                                           1.5s
 => => extracting sha256:ea56f685404adf81680322f152d2cfec62115b30dda481c2c450078315beb508                                                                                           0.0s
 => [web internal] load build context                                                                                                                                               0.0s
 => => transferring context: 1.99kB                                                                                                                                                 0.0s
 => [web 2/5] WORKDIR /app                                                                                                                                                          0.2s
 => [web 3/5] COPY requirements.txt .                                                                                                                                               0.0s
 => [web 4/5] RUN pip install -r requirements.txt                                                                                                                                   6.3s
 => [web 5/5] COPY . .                                                                                                                                                              0.1s 
 => [web] exporting to image                                                                                                                                                        0.4s 
 => => exporting layers                                                                                                                                                             0.4s 
 => => writing image sha256:7d4b57b1d9b145aea60e86f3d5cd1dd72a33e1a35b4c6dadd50b1648464fd17e                                                                                        0.0s 
 => => naming to docker.io/library/configurable-flask-app-web                                                                                                                       0.0s 
 => [web] resolving provenance for metadata file                                                                                                                                    0.0s 
[+] Running 4/4
 ✔ Network configurable-flask-app_default   Created                                                                                                                                 0.4s 
 ✔ Volume "configurable-flask-app_db_data"  Created                                                                                                                                 0.0s 
 ✔ Container configurable-flask-app-db-1    Healthy                                                                                                                                 6.5s 
 ✔ Container configurable-flask-app-web-1   Started                                                                                                                                 7.5s 
$ 
$ docker ps
CONTAINER ID   IMAGE                        COMMAND                  CREATED          STATUS                    PORTS                                       NAMES
3895d5839125   configurable-flask-app-web   "python app.py"          15 seconds ago   Up 8 seconds              0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   configurable-flask-app-web-1
1d5137399371   postgres:15                  "docker-entrypoint.s…"   15 seconds ago   Up 15 seconds (healthy)   5432/tcp                                    configurable-flask-app-db-1
725b63aad69c   alpine                       "sleep 1000"             9 minutes ago    Up 9 minutes                                                          envtest
$ 
$ 
$ curl http://localhost:5000/
{"environment":"development"}
$ 
$ curl -X POST -H "Content-Type: application/json" \
     -d '{"task":"Configurable app works!"}' \
     http://localhost:5000/tasks
<!doctype html>
<html lang=en>
<title>500 Internal Server Error</title>
<h1>Internal Server Error</h1>
<p>The server encountered an internal error and was unable to complete your request. Either the server is overloaded or there is an error in the application.</p>
$ 
$ curl http://localhost:5000/tasks
<!doctype html>
<html lang=en>
<title>500 Internal Server Error</title>
<h1>Internal Server Error</h1>
<p>The server encountered an internal error and was unable to complete your request. Either the server is overloaded or there is an error in the application.</p>
$ 
$ docker logs configurable-flask-app-web-1
 * Serving Flask app 'app'
 * Debug mode: off
WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
 * Running on all addresses (0.0.0.0)
 * Running on http://127.0.0.1:5000
 * Running on http://172.17.0.3:5000
Press CTRL+C to quit
172.17.0.1 - - [10/Nov/2025 10:09:52] "GET / HTTP/1.1" 200 -
[2025-11-10 10:10:01,074] ERROR in app: Exception on /tasks [POST]
Traceback (most recent call last):
  File "/usr/local/lib/python3.9/site-packages/flask/app.py", line 1511, in wsgi_app
    response = self.full_dispatch_request()
  File "/usr/local/lib/python3.9/site-packages/flask/app.py", line 919, in full_dispatch_request
    rv = self.handle_user_exception(e)
  File "/usr/local/lib/python3.9/site-packages/flask/app.py", line 917, in full_dispatch_request
    rv = self.dispatch_request()
  File "/usr/local/lib/python3.9/site-packages/flask/app.py", line 902, in dispatch_request
    return self.ensure_sync(self.view_functions[rule.endpoint])(**view_args)  # type: ignore[no-any-return]
  File "/app/app.py", line 45, in add_task
    cur.execute("INSERT INTO tasks (description) VALUES (%s);", (task,))
psycopg2.errors.UndefinedTable: relation "tasks" does not exist
LINE 1: INSERT INTO tasks (description) VALUES ('Configurable app wo...
                    ^

172.17.0.1 - - [10/Nov/2025 10:10:01] "POST /tasks HTTP/1.1" 500 -
[2025-11-10 10:10:17,731] ERROR in app: Exception on /tasks [GET]
Traceback (most recent call last):
  File "/usr/local/lib/python3.9/site-packages/flask/app.py", line 1511, in wsgi_app
    response = self.full_dispatch_request()
  File "/usr/local/lib/python3.9/site-packages/flask/app.py", line 919, in full_dispatch_request
    rv = self.handle_user_exception(e)
  File "/usr/local/lib/python3.9/site-packages/flask/app.py", line 917, in full_dispatch_request
    rv = self.dispatch_request()
  File "/usr/local/lib/python3.9/site-packages/flask/app.py", line 902, in dispatch_request
    return self.ensure_sync(self.view_functions[rule.endpoint])(**view_args)  # type: ignore[no-any-return]
  File "/app/app.py", line 33, in get_tasks
    cur.execute("SELECT * FROM tasks;")
psycopg2.errors.UndefinedTable: relation "tasks" does not exist
LINE 1: SELECT * FROM tasks;
                      ^

172.17.0.1 - - [10/Nov/2025 10:10:17] "GET /tasks HTTP/1.1" 500 -
$ 
$ 
$ vi app/app.py 
$ cat app/app.py 
from flask import Flask, jsonify, request
import psycopg2
from config import DevelopmentConfig, TestingConfig, ProductionConfig
import os

env = os.getenv("APP_ENV", "development")

if env == "production":
    config = ProductionConfig()
elif env == "testing":
    config = TestingConfig()
else:
    config = DevelopmentConfig()

app = Flask(__name__)

def get_connection():
    return psycopg2.connect(
        host=config.DB_HOST,
        database=config.DB_NAME,
        user=config.DB_USER,
        password=config.DB_PASS,
    )

@app.route("/")
def index():
    return jsonify({"environment": config.ENV_NAME})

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
    # Initialize DB table if it doesn't exist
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

$ docker compose down
WARN[0000] /root/configurable-flask-app/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 3/3
 ✔ Container configurable-flask-app-web-1  Removed                                                                       10.4s 
 ✔ Container configurable-flask-app-db-1   Removed                                                                        0.3s 
 ✔ Network configurable-flask-app_default  Removed                                                                        0.3s 
$ 
$ docker ps
CONTAINER ID   IMAGE     COMMAND        CREATED          STATUS          PORTS     NAMES
725b63aad69c   alpine    "sleep 1000"   12 minutes ago   Up 12 minutes             envtest
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND        CREATED          STATUS          PORTS     NAMES
725b63aad69c   alpine    "sleep 1000"   12 minutes ago   Up 12 minutes             envtest
$ 
$ 
$ docker rm $(docker ps -aq)
Error response from daemon: cannot remove container "/envtest": container is running: stop the container before removing or force remove
$ docker rm -f $(docker ps -aq)
725b63aad69c
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ 
$ docker compose up -d --build
WARN[0000] /root/configurable-flask-app/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Building 30.9s (11/11) FINISHED                                                                                                                                       docker:default
 => [web internal] load build definition from Dockerfile                                                                                                                            0.0s
 => => transferring dockerfile: 184B                                                                                                                                                0.0s
 => [web internal] load metadata for docker.io/library/python:3.9-slim                                                                                                             30.8s
 => [web internal] load .dockerignore                                                                                                                                               0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [web 1/5] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                        0.0s
 => [web internal] load build context                                                                                                                                               0.0s
 => => transferring context: 1.70kB                                                                                                                                                 0.0s
 => CACHED [web 2/5] WORKDIR /app                                                                                                                                                   0.0s
 => CACHED [web 3/5] COPY requirements.txt .                                                                                                                                        0.0s
 => CACHED [web 4/5] RUN pip install -r requirements.txt                                                                                                                            0.0s
 => [web 5/5] COPY . .                                                                                                                                                              0.0s
 => [web] exporting to image                                                                                                                                                        0.0s
 => => exporting layers                                                                                                                                                             0.0s
 => => writing image sha256:494cf121ef1f8f4f879baf6aed9f4209551ab8bc0f0b481374ecc8e2acd4d70b                                                                                        0.0s
 => => naming to docker.io/library/configurable-flask-app-web                                                                                                                       0.0s
 => [web] resolving provenance for metadata file                                                                                                                                    0.0s
[+] Running 3/3
 ✔ Network configurable-flask-app_default  Created                                                                                                                                  0.4s 
 ✔ Container configurable-flask-app-db-1   Healthy                                                                                                                                  6.5s 
 ✔ Container configurable-flask-app-web-1  Started                                                                                                                                  7.3s 
$ 
$ docker ps
CONTAINER ID   IMAGE                        COMMAND                  CREATED          STATUS                    PORTS                                       NAMES
0108371b26fe   configurable-flask-app-web   "python app.py"          16 seconds ago   Up 8 seconds              0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   configurable-flask-app-web-1
d5ac1d9da03d   postgres:15                  "docker-entrypoint.s…"   16 seconds ago   Up 15 seconds (healthy)   5432/tcp                                    configurable-flask-app-db-1
$ 
$ 
$ curl http://localhost:5000/
{"environment":"development"}
$ 
$ 
$ curl -X POST -H "Content-Type: application/json" \
     -d '{"task":"Configurable app works!"}' \
     http://localhost:5000/tasks
{"status":"Task added"}
$ 
$ curl http://localhost:5000/tasks
[[1,"Configurable app works!"]]
$ 
$ 
$ vi .env 
$ cat .env 
APP_ENV=production
DB_HOST=db
DB_NAME=tasks
DB_USER=user
DB_PASS=pass

$ docker compose down
WARN[0000] /root/configurable-flask-app/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 3/3
 ✔ Container configurable-flask-app-web-1  Removed                                                                       10.4s 
 ✔ Container configurable-flask-app-db-1   Removed                                                                        0.3s 
 ✔ Network configurable-flask-app_default  Removed                                                                        0.3s 
$ docker compose up -d --build
WARN[0000] /root/configurable-flask-app/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Building 30.9s (11/11) FINISHED                                                                             docker:default
 => [web internal] load build definition from Dockerfile                                                                  0.0s
 => => transferring dockerfile: 184B                                                                                      0.0s
 => [web internal] load metadata for docker.io/library/python:3.9-slim                                                   30.9s
 => [web internal] load .dockerignore                                                                                     0.0s
 => => transferring context: 2B                                                                                           0.0s
 => [web 1/5] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf173  0.0s
 => [web internal] load build context                                                                                     0.0s
 => => transferring context: 122B                                                                                         0.0s
 => CACHED [web 2/5] WORKDIR /app                                                                                         0.0s
 => CACHED [web 3/5] COPY requirements.txt .                                                                              0.0s
 => CACHED [web 4/5] RUN pip install -r requirements.txt                                                                  0.0s
 => CACHED [web 5/5] COPY . .                                                                                             0.0s
 => [web] exporting to image                                                                                              0.0s
 => => exporting layers                                                                                                   0.0s
 => => writing image sha256:494cf121ef1f8f4f879baf6aed9f4209551ab8bc0f0b481374ecc8e2acd4d70b                              0.0s
 => => naming to docker.io/library/configurable-flask-app-web                                                             0.0s
 => [web] resolving provenance for metadata file                                                                          0.0s
[+] Running 3/3
 ✔ Network configurable-flask-app_default  Created                                                                        0.3s 
 ✔ Container configurable-flask-app-db-1   Healthy                                                                        6.5s 
 ✔ Container configurable-flask-app-web-1  Started                                                                        7.3s 
$ 
$ curl http://localhost:5000/
{"environment":"production"}
$ 
$ curl http://localhost:5000/tasks
[[1,"Configurable app works!"]]
$ 
$ 