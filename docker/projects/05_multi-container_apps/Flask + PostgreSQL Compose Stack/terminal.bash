$ ls
workspace
$ mkdir -p compose-flask-postgres/app/
$ cd compose-flask-postgres/
$ vi app/app.py
$ vi app/requirements.txt
$ vi app/Dockerfile
$ 
$ 
$ vi docker-compose.yml
$ ls -l app/
total 12
-rw-r--r-- 1 root root  145 Nov 10 09:00 Dockerfile
-rw-r--r-- 1 root root 1301 Nov 10 09:00 app.py
-rw-r--r-- 1 root root   23 Nov 10 09:00 requirements.txt
$ cat app/
cat: app/: Is a directory
$ cat app/app.py 
from flask import Flask, request, jsonify
import psycopg2
import os

app = Flask(__name__)

DB_HOST = os.environ.get("DB_HOST", "db")
DB_NAME = os.environ.get("DB_NAME", "tasksdb")
DB_USER = os.environ.get("DB_USER", "user")
DB_PASS = os.environ.get("DB_PASS", "password")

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

$ 
$ 
$ cat app/requirements.txt 
flask
psycopg2-binary

$ cat app/Dockerfile 
FROM python:3.9-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .

EXPOSE 5000
CMD ["python", "app.py"]

$ 
$ cat docker-compose.yml 
version: "3.8"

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
      retries: 5
    volumes:
      - db_data:/var/lib/postgresql/data

  web:
    build: ./app
    command: python app.py
    ports:
      - "5000:5000"
    depends_on:
      db:
        condition: service_healthy
    environment:                     # ✅ add this section
      DB_HOST: db
      DB_NAME: tasks
      DB_USER: user
      DB_PASS: pass

volumes:
  db_data:

$ 
$ 
$ ls
app  docker-compose.yml
$ docker compose up --build
WARN[0000] /root/compose-flask-postgres/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 15/15
 ✔ db Pulled                                                                                                                                                                        6.6s 
   ✔ d7ecded7702a Pull complete                                                                                                                                                     1.8s 
   ✔ 8b09ea105972 Pull complete                                                                                                                                                     1.8s 
   ✔ 56b53d96dd0d Pull complete                                                                                                                                                     2.0s 
   ✔ 44b3051f3ad0 Pull complete                                                                                                                                                     2.1s 
   ✔ faad4e39e5e8 Pull complete                                                                                                                                                     2.4s 
   ✔ ffb2624038a2 Pull complete                                                                                                                                                     2.5s 
   ✔ 76ca22d683ce Pull complete                                                                                                                                                     2.5s 
   ✔ 9973b7cb7315 Pull complete                                                                                                                                                     2.5s 
   ✔ 51fc08ce70d7 Pull complete                                                                                                                                                     5.6s 
   ✔ 9af2c126bfa4 Pull complete                                                                                                                                                     5.6s 
   ✔ c770ce63d8d6 Pull complete                                                                                                                                                     5.6s 
   ✔ cac3bf1050ae Pull complete                                                                                                                                                     5.6s 
   ✔ c52915258089 Pull complete                                                                                                                                                     5.6s 
   ✔ d44c0223edf8 Pull complete                                                                                                                                                     5.6s 
[+] Building 36.3s (11/11) FINISHED                                                                                                                                       docker:default
 => [web internal] load build definition from Dockerfile                                                                                                                            0.0s
 => => transferring dockerfile: 184B                                                                                                                                                0.0s
 => [web internal] load metadata for docker.io/library/python:3.9-slim                                                                                                             30.4s
 => [web internal] load .dockerignore                                                                                                                                               0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [web 1/5] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                        2.6s
 => => resolve docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                            0.0s
 => => sha256:fc74430849022d13b0d44b8969a953f842f59c6e9d1a0c2c83d710affa286c08 13.88MB / 13.88MB                                                                                    0.4s
 => => sha256:ea56f685404adf81680322f152d2cfec62115b30dda481c2c450078315beb508 251B / 251B                                                                                          0.0s
 => => sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b 10.36kB / 10.36kB                                                                                    0.0s
 => => sha256:dad5b29e3506c35e0fd222736f4d4ef25d21b219acdd73f7bb41d59996ca8e0d 1.74kB / 1.74kB                                                                                      0.0s
 => => sha256:085da638e1b8a449514c3fda83ff50a3bffae4418b050cfacd87e5722071f497 5.40kB / 5.40kB                                                                                      0.0s
 => => sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d 29.78MB / 29.78MB                                                                                    0.4s
 => => sha256:b3ec39b36ae8c03a3e09854de4ec4aa08381dfed84a9daa075048c2e3df3881d 1.29MB / 1.29MB                                                                                      0.0s
 => => extracting sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d                                                                                           1.0s
 => => extracting sha256:b3ec39b36ae8c03a3e09854de4ec4aa08381dfed84a9daa075048c2e3df3881d                                                                                           0.1s
 => => extracting sha256:fc74430849022d13b0d44b8969a953f842f59c6e9d1a0c2c83d710affa286c08                                                                                           0.8s
 => => extracting sha256:ea56f685404adf81680322f152d2cfec62115b30dda481c2c450078315beb508                                                                                           0.0s
 => [web internal] load build context                                                                                                                                               0.0s
 => => transferring context: 1.59kB                                                                                                                                                 0.0s
 => [web 2/5] WORKDIR /app                                                                                                                                                          0.1s
 => [web 3/5] COPY requirements.txt .                                                                                                                                               0.0s
 => [web 4/5] RUN pip install -r requirements.txt                                                                                                                                   2.9s
 => [web 5/5] COPY . .                                                                                                                                                              0.0s 
 => [web] exporting to image                                                                                                                                                        0.2s 
 => => exporting layers                                                                                                                                                             0.2s 
 => => writing image sha256:6a58a38b4301b97a3e83012a5db221459833360b510f881e52708e0dee3b0d38                                                                                        0.0s 
 => => naming to docker.io/library/compose-flask-postgres-web                                                                                                                       0.0s 
 => [web] resolving provenance for metadata file                                                                                                                                    0.0s 
[+] Running 4/3
 ✔ Network compose-flask-postgres_default   Created                                                                                                                                 0.1s 
 ✔ Volume "compose-flask-postgres_db_data"  Created                                                                                                                                 0.0s 
 ✔ Container compose-flask-postgres-db-1    Created                                                                                                                                 0.0s 
 ✔ Container compose-flask-postgres-web-1   Created                                                                                                                                 0.1s 
Attaching to db-1, web-1
db-1   | The files belonging to this database system will be owned by user "postgres".
db-1   | This user must also own the server process.
db-1   | 
db-1   | The database cluster will be initialized with locale "en_US.utf8".
db-1   | The default database encoding has accordingly been set to "UTF8".
db-1   | The default text search configuration will be set to "english".
db-1   | 
db-1   | Data page checksums are disabled.
db-1   | 
db-1   | fixing permissions on existing directory /var/lib/postgresql/data ... ok
db-1   | creating subdirectories ... ok
db-1   | selecting dynamic shared memory implementation ... posix
db-1   | selecting default max_connections ... 100
db-1   | selecting default shared_buffers ... 128MB
db-1   | selecting default time zone ... Etc/UTC
db-1   | creating configuration files ... ok
db-1   | running bootstrap script ... ok
db-1   | performing post-bootstrap initialization ... ok
db-1   | initdb: warning: enabling "trust" authentication for local connections
db-1   | initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb.
db-1   | syncing data to disk ... ok
db-1   | 
db-1   | 
db-1   | Success. You can now start the database server using:
db-1   | 
db-1   |     pg_ctl -D /var/lib/postgresql/data -l logfile start
db-1   | 
db-1   | waiting for server to start....2025-11-10 09:02:59.036 UTC [102] LOG:  starting PostgreSQL 15.14 (Debian 15.14-1.pgdg13+1) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
db-1   | 2025-11-10 09:02:59.036 UTC [102] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
db-1   | 2025-11-10 09:02:59.038 UTC [105] LOG:  database system was shut down at 2025-11-10 09:02:58 UTC
db-1   | 2025-11-10 09:02:59.042 UTC [102] LOG:  database system is ready to accept connections
db-1   |  done
db-1   | server started
db-1   | CREATE DATABASE
db-1   | 
db-1   | 
db-1   | /usr/local/bin/docker-entrypoint.sh: ignoring /docker-entrypoint-initdb.d/*
db-1   | 
db-1   | 2025-11-10 09:02:59.210 UTC [102] LOG:  received fast shutdown request
db-1   | waiting for server to shut down....2025-11-10 09:02:59.211 UTC [102] LOG:  aborting any active transactions
db-1   | 2025-11-10 09:02:59.213 UTC [102] LOG:  background worker "logical replication launcher" (PID 108) exited with exit code 1
db-1   | 2025-11-10 09:02:59.214 UTC [103] LOG:  shutting down
db-1   | 2025-11-10 09:02:59.214 UTC [103] LOG:  checkpoint starting: shutdown immediate
db-1   | 2025-11-10 09:02:59.241 UTC [103] LOG:  checkpoint complete: wrote 922 buffers (5.6%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.023 s, sync=0.004 s, total=0.028 s; sync files=301, longest=0.001 s, average=0.001 s; distance=4239 kB, estimate=4239 kB
db-1   | 2025-11-10 09:02:59.254 UTC [102] LOG:  database system is shut down
db-1   |  done
db-1   | server stopped
db-1   | 
db-1   | PostgreSQL init process complete; ready for start up.
db-1   | 
db-1   | 2025-11-10 09:02:59.340 UTC [1] LOG:  starting PostgreSQL 15.14 (Debian 15.14-1.pgdg13+1) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
db-1   | 2025-11-10 09:02:59.340 UTC [1] LOG:  listening on IPv4 address "0.0.0.0", port 5432
db-1   | 2025-11-10 09:02:59.340 UTC [1] LOG:  listening on IPv6 address "::", port 5432
db-1   | 2025-11-10 09:02:59.341 UTC [1] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
db-1   | 2025-11-10 09:02:59.345 UTC [118] LOG:  database system was shut down at 2025-11-10 09:02:59 UTC
db-1   | 2025-11-10 09:02:59.350 UTC [1] LOG:  database system is ready to accept connections
db-1   | 2025-11-10 09:03:03.537 UTC [129] FATAL:  database "user" does not exist
web-1  |  * Serving Flask app 'app'
web-1  |  * Debug mode: off
web-1  | WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
web-1  |  * Running on all addresses (0.0.0.0)
web-1  |  * Running on http://127.0.0.1:5000
web-1  |  * Running on http://172.17.0.3:5000
web-1  | Press CTRL+C to quit
db-1   | 2025-11-10 09:03:08.610 UTC [138] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:03:13.680 UTC [146] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:03:18.750 UTC [154] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:03:23.824 UTC [162] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:03:28.898 UTC [170] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:03:33.976 UTC [179] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:03:39.049 UTC [187] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:03:44.129 UTC [195] FATAL:  database "user" does not exist
web-1  | 172.17.0.1 - - [10/Nov/2025 09:03:44] "POST /tasks HTTP/1.1" 201 -
db-1   | 2025-11-10 09:03:49.206 UTC [204] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:03:54.289 UTC [213] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:03:59.359 UTC [221] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:04:04.429 UTC [229] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:04:09.513 UTC [238] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:04:14.584 UTC [246] FATAL:  database "user" does not exist
web-1  | 172.17.0.1 - - [10/Nov/2025 09:04:18] "GET /tasks HTTP/1.1" 200 -
db-1   | 2025-11-10 09:04:19.673 UTC [255] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:04:24.739 UTC [263] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:04:29.808 UTC [272] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:04:34.892 UTC [280] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:04:39.980 UTC [288] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:04:45.051 UTC [296] FATAL:  database "user" does not exist
db-1   | 2025-11-10 09:04:50.123 UTC [305] FATAL:  database "user" does not exist
web-1 exited with code 137
db-1   | 2025-11-10 09:04:51.616 UTC [1] LOG:  received fast shutdown request
db-1   | 2025-11-10 09:04:51.617 UTC [1] LOG:  aborting any active transactions
db-1   | 2025-11-10 09:04:51.619 UTC [1] LOG:  background worker "logical replication launcher" (PID 121) exited with exit code 1
db-1   | 2025-11-10 09:04:51.620 UTC [116] LOG:  shutting down
db-1   | 2025-11-10 09:04:51.621 UTC [116] LOG:  checkpoint starting: shutdown immediate
db-1   | 2025-11-10 09:04:51.626 UTC [116] LOG:  checkpoint complete: wrote 95 buffers (0.6%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.004 s, sync=0.002 s, total=0.006 s; sync files=52, longest=0.001 s, average=0.001 s; distance=404 kB, estimate=404 kB
db-1   | 2025-11-10 09:04:51.635 UTC [1] LOG:  database system is shut down
db-1 exited with code 0
$ docker compose up -d
WARN[0000] /root/compose-flask-postgres/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 3/3
 ✔ Network compose-flask-postgres_default  Created                                                                                                                                  0.1s 
 ✔ Container compose-flask-postgres-db-1   Healthy                                                                                                                                  6.0s 
 ✔ Container compose-flask-postgres-web-1  Started                                                                                                                                  6.4s 
$ 