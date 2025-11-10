$ docker compose ps
no configuration file provided: not found
$ cd compose-flask-postgres/
$ docker compose ps
NAME                           IMAGE                        COMMAND                  SERVICE   CREATED         STATUS                   PORTS
compose-flask-postgres-db-1    postgres:15                  "docker-entrypoint.s…"   db        5 minutes ago   Up 5 minutes (healthy)   5432/tcp
compose-flask-postgres-web-1   compose-flask-postgres-web   "python app.py"          web       5 minutes ago   Up 5 minutes             0.0.0.0:5000->5000/tcp, :::5000->5000/tcp
$ docker compose ps
NAME                          IMAGE         COMMAND                  SERVICE   CREATED         STATUS                   PORTS
compose-flask-postgres-db-1   postgres:15   "docker-entrypoint.s…"   db        6 minutes ago   Up 6 minutes (healthy)   5432/tcp
$ docker compose ps
NAME                          IMAGE         COMMAND                  SERVICE   CREATED          STATUS                    PORTS
compose-flask-postgres-db-1   postgres:15   "docker-entrypoint.s…"   db        10 seconds ago   Up 10 seconds (healthy)   5432/tcp
$ curl http://localhost/tasks
curl: (7) Failed to connect to localhost port 80 after 0 ms: Couldn't connect to server
$ docker ps -a
CONTAINER ID   IMAGE                        COMMAND                  CREATED          STATUS                      PORTS      NAMES
6e0dd8ebc643   nginx:latest                 "/docker-entrypoint.…"   59 seconds ago   Exited (1) 52 seconds ago              compose-flask-postgres-nginx-1
d49893fea8df   compose-flask-postgres-web   "python app.py"          59 seconds ago   Exited (1) 52 seconds ago              compose-flask-postgres-web-1
10428b518a65   postgres:15                  "docker-entrypoint.s…"   59 seconds ago   Up 59 seconds (healthy)     5432/tcp   compose-flask-postgres-db-1
$ docker logs compose-flask-postgres-nginx-1
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2025/11/10 09:12:18 [emerg] 1#1: host not found in upstream "web:5000" in /etc/nginx/nginx.conf:5
nginx: [emerg] host not found in upstream "web:5000" in /etc/nginx/nginx.conf:5
$ docker compose ps
WARN[0000] /root/compose-flask-postgres/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
NAME      IMAGE     COMMAND   SERVICE   CREATED   STATUS    PORTS
$ docker compose ps
WARN[0000] /root/compose-flask-postgres/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
NAME                             IMAGE                        COMMAND                  SERVICE   CREATED          STATUS                    PORTS
compose-flask-postgres-db-1      postgres:15                  "docker-entrypoint.s…"   db        10 seconds ago   Up 10 seconds (healthy)   5432/tcp
compose-flask-postgres-nginx-1   nginx:latest                 "/docker-entrypoint.…"   nginx     10 seconds ago   Up 4 seconds              0.0.0.0:80->80/tcp, :::80->80/tcp
compose-flask-postgres-web-1     compose-flask-postgres-web   "python app.py"          web       10 seconds ago   Up 4 seconds              5000/tcp
$ 
$ curl http://localhost/tasks
[]
$ curl -X POST -H "Content-Type: application/json" \
     -d '{"task": "Learn reverse proxy"}' \
     http://localhost/tasks
{"status":"Task added"}
$ 
$ curl -X POST -H "Content-Type: application/json" \
     -d '{"task": "Write Docker tutorial"}' \
     http://localhost:5000/tasks
curl: (7) Failed to connect to localhost port 5000 after 0 ms: Couldn't connect to server
$ curl -X POST -H "Content-Type: application/json"      -d '{"task": "Write Docker tutorial"}'      http://localhos/tasks
curl: (6) Could not resolve host: localhos
$ curl -X POST -H "Content-Type: application/json"      -d '{"task": "Write Docker tutorial"}'      http://localhost/tasks
{"status":"Task added"}
$ 
$ 
$ curl http://localhost:5000/tasks
curl: (7) Failed to connect to localhost port 5000 after 0 ms: Couldn't connect to server
$ curl http://localhost/tasks
[[1,"Learn reverse proxy"],[2,"Write Docker tutorial"]]
$ 