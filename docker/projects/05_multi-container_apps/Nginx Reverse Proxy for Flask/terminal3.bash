$ cd compose-flask-postgres/
$ ls
app  docker-compose.yml
$ ls app/
Dockerfile  app.py  requirements.txt
$ 
$ mkdir nginx
$ cd nginx/
$ vi nginx.conf
$ vcd ..
bash: vcd: command not found
$ cd ..
$ vi docker-compose.yml 
$ cat docker-compose.yml 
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
    expose:
      - "5000"
    depends_on:
      db:
        condition: service_healthy

  nginx:
    image: nginx:latest
    ports:
      - "80:80"
    volumes:
      - ./nginx/nginx.conf:/etc/nginx/nginx.conf:ro
    depends_on:
      - web

volumes:
  db_data:

$ 
$ 
$ docker compose up -d --build
[+] Running 8/8
 ✔ nginx Pulled                                                                                                                                                                     2.0s 
   ✔ d7ecded7702a Already exists                                                                                                                                                    0.0s 
   ✔ 266626526d42 Pull complete                                                                                                                                                     1.1s 
   ✔ 320b0949be89 Pull complete                                                                                                                                                     1.1s 
   ✔ d921c57c6a81 Pull complete                                                                                                                                                     1.1s 
   ✔ 9def903993e4 Pull complete                                                                                                                                                     1.2s 
   ✔ 52bc359bcbd7 Pull complete                                                                                                                                                     1.2s 
   ✔ e2f8e296d9df Pull complete                                                                                                                                                     1.2s 
[+] Building 30.4s (11/11) FINISHED                                                                                                                                       docker:default
 => [web internal] load build definition from Dockerfile                                                                                                                            0.0s
 => => transferring dockerfile: 184B                                                                                                                                                0.0s
 => [web internal] load metadata for docker.io/library/python:3.9-slim                                                                                                             30.3s
 => [web internal] load .dockerignore                                                                                                                                               0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [web 1/5] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                        0.0s
 => [web internal] load build context                                                                                                                                               0.0s
 => => transferring context: 93B                                                                                                                                                    0.0s
 => CACHED [web 2/5] WORKDIR /app                                                                                                                                                   0.0s
 => CACHED [web 3/5] COPY requirements.txt .                                                                                                                                        0.0s
 => CACHED [web 4/5] RUN pip install -r requirements.txt                                                                                                                            0.0s
 => CACHED [web 5/5] COPY . .                                                                                                                                                       0.0s
 => [web] exporting to image                                                                                                                                                        0.0s
 => => exporting layers                                                                                                                                                             0.0s
 => => writing image sha256:6a58a38b4301b97a3e83012a5db221459833360b510f881e52708e0dee3b0d38                                                                                        0.0s
 => => naming to docker.io/library/compose-flask-postgres-web                                                                                                                       0.0s
 => [web] resolving provenance for metadata file                                                                                                                                    0.0s
[+] Running 3/3
 ✔ Container compose-flask-postgres-db-1     Healthy                                                                                                                               10.8s 
 ✔ Container compose-flask-postgres-web-1    Started                                                                                                                               11.2s 
 ✔ Container compose-flask-postgres-nginx-1  Started                                                                                                                                1.4s 
$ 
$ docker compose down
[+] Running 4/4
 ✔ Container compose-flask-postgres-nginx-1  Removed                                                                                                                                0.0s 
 ✔ Container compose-flask-postgres-web-1    Removed                                                                                                                                0.0s 
 ✔ Container compose-flask-postgres-db-1     Removed                                                                                                                                0.2s 
 ✔ Network compose-flask-postgres_default    Removed                                                                                                                                0.3s 
$ docker compose up -d --build
[+] Building 0.4s (11/11) FINISHED                                                                                                                                        docker:default
 => [web internal] load build definition from Dockerfile                                                                                                                            0.0s
 => => transferring dockerfile: 184B                                                                                                                                                0.0s
 => [web internal] load metadata for docker.io/library/python:3.9-slim                                                                                                              0.3s
 => [web internal] load .dockerignore                                                                                                                                               0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [web 1/5] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                        0.0s
 => [web internal] load build context                                                                                                                                               0.0s
 => => transferring context: 93B                                                                                                                                                    0.0s
 => CACHED [web 2/5] WORKDIR /app                                                                                                                                                   0.0s
 => CACHED [web 3/5] COPY requirements.txt .                                                                                                                                        0.0s
 => CACHED [web 4/5] RUN pip install -r requirements.txt                                                                                                                            0.0s
 => CACHED [web 5/5] COPY . .                                                                                                                                                       0.0s
 => [web] exporting to image                                                                                                                                                        0.0s
 => => exporting layers                                                                                                                                                             0.0s
 => => writing image sha256:6a58a38b4301b97a3e83012a5db221459833360b510f881e52708e0dee3b0d38                                                                                        0.0s
 => => naming to docker.io/library/compose-flask-postgres-web                                                                                                                       0.0s
 => [web] resolving provenance for metadata file                                                                                                                                    0.0s
[+] Running 4/4
 ✔ Network compose-flask-postgres_default    Created                                                                                                                                0.1s 
 ✔ Container compose-flask-postgres-db-1     Healthy                                                                                                                                6.0s 
 ✔ Container compose-flask-postgres-web-1    Started                                                                                                                                6.3s 
 ✔ Container compose-flask-postgres-nginx-1  Started                                                                                                                                6.7s 
$ docker compose down -v
[+] Running 5/5
 ✔ Container compose-flask-postgres-nginx-1  Removed                                                                                                                                0.0s 
 ✔ Container compose-flask-postgres-web-1    Removed                                                                                                                                0.0s 
 ✔ Container compose-flask-postgres-db-1     Removed                                                                                                                                0.1s 
 ✔ Volume compose-flask-postgres_db_data     Removed                                                                                                                                0.1s 
 ✔ Network compose-flask-postgres_default    Removed                                                                                                                                0.3s 
$ vi docker-compose.yml 
$ cat docker-compose.yml 
version: "3.8"

services:
  db:
    image: postgres:15
    environment:
      POSTGRES_USER: user
      POSTGRES_PASSWORD: pass
      POSTGRES_DB: tasks
    networks:
      - appnet
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U user"]
      interval: 5s
      retries: 5

  web:
    build: ./app
    command: python app.py
    environment:
      DB_HOST: db
      DB_NAME: tasks
      DB_USER: user
      DB_PASS: pass
    depends_on:
      db:
        condition: service_healthy
    networks:
      - appnet

  nginx:
    image: nginx:latest
    ports:
      - "80:80"
    depends_on:
      - web
    volumes:
      - ./nginx/nginx.conf:/etc/nginx/nginx.conf:ro
    networks:
      - appnet

networks:
  appnet:

$ cat nginx/nginx.conf 
events {}

http {
    upstream flask_app {
        server web:5000;   # service name and port from docker-compose
    }

    server {
        listen 80;

        location / {
            proxy_pass http://flask_app;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }
    }
}

$ 
$ docker compose up -d --build
WARN[0000] /root/compose-flask-postgres/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Building 30.8s (11/11) FINISHED                                                                                                                                       docker:default
 => [web internal] load build definition from Dockerfile                                                                                                                            0.0s
 => => transferring dockerfile: 184B                                                                                                                                                0.0s
 => [web internal] load metadata for docker.io/library/python:3.9-slim                                                                                                             30.8s
 => [web internal] load .dockerignore                                                                                                                                               0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [web 1/5] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                        0.0s
 => [web internal] load build context                                                                                                                                               0.0s
 => => transferring context: 93B                                                                                                                                                    0.0s
 => CACHED [web 2/5] WORKDIR /app                                                                                                                                                   0.0s
 => CACHED [web 3/5] COPY requirements.txt .                                                                                                                                        0.0s
 => CACHED [web 4/5] RUN pip install -r requirements.txt                                                                                                                            0.0s
 => CACHED [web 5/5] COPY . .                                                                                                                                                       0.0s
 => [web] exporting to image                                                                                                                                                        0.0s
 => => exporting layers                                                                                                                                                             0.0s
 => => writing image sha256:6a58a38b4301b97a3e83012a5db221459833360b510f881e52708e0dee3b0d38                                                                                        0.0s
 => => naming to docker.io/library/compose-flask-postgres-web                                                                                                                       0.0s
 => [web] resolving provenance for metadata file                                                                                                                                    0.0s
[+] Running 4/4
 ✔ Network compose-flask-postgres_appnet     Created                                                                                                                                0.1s 
 ✔ Container compose-flask-postgres-db-1     Healthy                                                                                                                                6.0s 
 ✔ Container compose-flask-postgres-web-1    Started                                                                                                                                6.3s 
 ✔ Container compose-flask-postgres-nginx-1  Started                                                                                                                                6.7s 
$ 