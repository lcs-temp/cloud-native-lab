$ docker ps
CONTAINER ID   IMAGE                        COMMAND                  CREATED          STATUS                    PORTS                                       NAMES
36f8acb9c68d   compose-flask-postgres-web   "python app.py"          24 seconds ago   Up 18 seconds             0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   compose-flask-postgres-web-1
36b104c21e07   postgres:15                  "docker-entrypoint.s…"   25 seconds ago   Up 24 seconds (healthy)   5432/tcp                                    compose-flask-postgres-db-1
$ docker compose ps
no configuration file provided: not found
$ cd compose-flask-postgres/
$ docker compose ps
WARN[0000] /root/compose-flask-postgres/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
NAME                           IMAGE                        COMMAND                  SERVICE   CREATED          STATUS                    PORTS
compose-flask-postgres-db-1    postgres:15                  "docker-entrypoint.s…"   db        39 seconds ago   Up 38 seconds (healthy)   5432/tcp
compose-flask-postgres-web-1   compose-flask-postgres-web   "python app.py"          web       38 seconds ago   Up 32 seconds             0.0.0.0:5000->5000/tcp, :::5000->5000/tcp
$ 
$ curl -X POST -H "Content-Type: application/json" \
     -d '{"task": "Write Docker tutorial"}' \
     http://localhost:5000/tasks
{"status":"Task added"}
$ 
$ curl http://localhost:5000/tasks
[[1,"Write Docker tutorial"]]
$ 
$ docker compose down
WARN[0000] /root/compose-flask-postgres/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 3/3
 ✔ Container compose-flask-postgres-web-1  Removed                                            10.2s 
 ✔ Container compose-flask-postgres-db-1   Removed                                             0.2s 
 ✔ Network compose-flask-postgres_default  Removed                                             0.3s 
$ docker ps           
$ docker compose ps
$ curl http://localhost:5000/tasks
curl: (7) Failed to connect to localhost port 5000 after 0 ms: Couldn't connect to server
$ docker ps
CONTAINER ID   IMAGE                        COMMAND                  CREATED          STATUS                    PORTS                                       NAMES
08f3b75018ba   compose-flask-postgres-web   "python app.py"          14 seconds ago   Up 7 seconds              0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   compose-flask-postgres-web-1
ded8b1896268   postgres:15                  "docker-entrypoint.s…"   14 seconds ago   Up 13 seconds (healthy)   5432/tcp                                    compose-flask-postgres-db-1
$ docker compose ps
WARN[0000] /root/compose-flask-postgres/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
NAME                           IMAGE                        COMMAND                  SERVICE   CREATED          STATUS                    PORTS
compose-flask-postgres-db-1    postgres:15                  "docker-entrypoint.s…"   db        18 seconds ago   Up 17 seconds (healthy)   5432/tcp
compose-flask-postgres-web-1   compose-flask-postgres-web   "python app.py"          web       18 seconds ago   Up 11 seconds             0.0.0.0:5000->5000/tcp, :::5000->5000/tcp
$ curl http://localhost:5000/tasks
[[1,"Write Docker tutorial"]]
$ 
$ 
exit









