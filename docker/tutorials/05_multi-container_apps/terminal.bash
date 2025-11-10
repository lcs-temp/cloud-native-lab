$ mkdir compose-playground && cd compose-playground
$ ls
$ pwd
/root/compose-playground
$ 
$ vi app.py
$ vi Dockerfile
$ vi docker-compose.yml
$ ls
Dockerfile  app.py  docker-compose.yml
$ docker compose version
Docker Compose version v2.29.1
$ 
$ docker compose up     
WARN[0000] /root/compose-playground/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 15/15
 ✔ db Pulled                                                                                                                                                                        7.2s 
   ✔ d7ecded7702a Pull complete                                                                                                                                                     3.0s 
   ✔ 8b09ea105972 Pull complete                                                                                                                                                     3.0s 
   ✔ 56b53d96dd0d Pull complete                                                                                                                                                     3.2s 
   ✔ 44b3051f3ad0 Pull complete                                                                                                                                                     3.2s 
   ✔ faad4e39e5e8 Pull complete                                                                                                                                                     3.6s 
   ✔ ffb2624038a2 Pull complete                                                                                                                                                     3.6s 
   ✔ 76ca22d683ce Pull complete                                                                                                                                                     3.6s 
   ✔ 9973b7cb7315 Pull complete                                                                                                                                                     3.6s 
   ✔ 51fc08ce70d7 Pull complete                                                                                                                                                     6.3s 
   ✔ 9af2c126bfa4 Pull complete                                                                                                                                                     6.4s 
   ✔ c770ce63d8d6 Pull complete                                                                                                                                                     6.4s 
   ✔ cac3bf1050ae Pull complete                                                                                                                                                     6.4s 
   ✔ c52915258089 Pull complete                                                                                                                                                     6.4s 
   ✔ d44c0223edf8 Pull complete                                                                                                                                                     6.4s 
[+] Building 34.2s (10/10) FINISHED                                                                                                                                       docker:default
 => [web internal] load build definition from Dockerfile                                                                                                                            0.0s
 => => transferring dockerfile: 145B                                                                                                                                                0.0s
 => [web internal] load metadata for docker.io/library/python:3.10-slim                                                                                                            30.3s
 => [web internal] load .dockerignore                                                                                                                                               0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [web 1/4] FROM docker.io/library/python:3.10-slim@sha256:975a1e200a16719060d391eea4ac66ee067d709cc22a32f4ca4737731eae36c0                                                       1.1s
 => => resolve docker.io/library/python:3.10-slim@sha256:975a1e200a16719060d391eea4ac66ee067d709cc22a32f4ca4737731eae36c0                                                           0.0s
 => => extracting sha256:03b7f5f69b041b1abff4207e69de41cedf65789880545196c035eaf5811d5659                                                                                           0.1s
 => => sha256:f708d86fc35f2c3d6cb1eb158f34d08b4765118060fac3e3a90309c93d9b8b54 5.48kB / 5.48kB                                                                                      0.0s
 => => sha256:03b7f5f69b041b1abff4207e69de41cedf65789880545196c035eaf5811d5659 1.29MB / 1.29MB                                                                                      0.0s
 => => sha256:cfba6d6670ccbd07cb56beb604a62b8845b258b6681c2e48550494be8cdd04f5 13.82MB / 13.82MB                                                                                    0.2s
 => => sha256:a09dc670095e3274f5c5b53f13f7809b550ebdbdb2d9fb9e32e1b18889d13fe5 248B / 248B                                                                                          0.0s
 => => sha256:975a1e200a16719060d391eea4ac66ee067d709cc22a32f4ca4737731eae36c0 10.37kB / 10.37kB                                                                                    0.0s
 => => sha256:2ade04f16d1e0bbde15b0a5a2586e180c060df230333e0d951660020557fcba4 1.75kB / 1.75kB                                                                                      0.0s
 => => extracting sha256:cfba6d6670ccbd07cb56beb604a62b8845b258b6681c2e48550494be8cdd04f5                                                                                           0.9s
 => => extracting sha256:a09dc670095e3274f5c5b53f13f7809b550ebdbdb2d9fb9e32e1b18889d13fe5                                                                                           0.0s
 => [web internal] load build context                                                                                                                                               0.0s
 => => transferring context: 1.03kB                                                                                                                                                 0.0s
 => [web 2/4] WORKDIR /app                                                                                                                                                          0.1s
 => [web 3/4] COPY . .                                                                                                                                                              0.0s
 => [web 4/4] RUN pip install flask psycopg2-binary                                                                                                                                 2.4s
 => [web] exporting to image                                                                                                                                                        0.1s 
 => => exporting layers                                                                                                                                                             0.1s 
 => => writing image sha256:eee4eac138104b7964b68955514c40eda5daa0c89117612a6d223d19f1abd123                                                                                        0.0s 
 => => naming to docker.io/library/compose-playground-web                                                                                                                           0.0s 
 => [web] resolving provenance for metadata file                                                                                                                                    0.0s 
[+] Running 3/1                                                                                                                                                                          
 ✔ Network compose-playground_default  Created                                                                                                                                      0.1s 
 ✔ Container compose-playground-db-1   Created                                                                                                                                      0.0s 
 ✔ Container compose-playground-web-1  Created                                                                                                                                      0.0s 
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
db-1   | syncing data to disk ... ok
db-1   | 
db-1   | 
db-1   | Success. You can now start the database server using:
db-1   | 
db-1   |     pg_ctl -D /var/lib/postgresql/data -l logfile start
db-1   | 
db-1   | initdb: warning: enabling "trust" authentication for local connections
db-1   | initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb.
db-1   | waiting for server to start....2025-11-10 08:30:38.354 UTC [102] LOG:  starting PostgreSQL 15.14 (Debian 15.14-1.pgdg13+1) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
db-1   | 2025-11-10 08:30:38.354 UTC [102] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
db-1   | 2025-11-10 08:30:38.357 UTC [105] LOG:  database system was shut down at 2025-11-10 08:30:38 UTC
db-1   | 2025-11-10 08:30:38.361 UTC [102] LOG:  database system is ready to accept connections
web-1  |  * Serving Flask app 'app'
web-1  |  * Debug mode: off
web-1  | WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
web-1  |  * Running on all addresses (0.0.0.0)
web-1  |  * Running on http://127.0.0.1:5000
web-1  |  * Running on http://172.17.0.3:5000
web-1  | Press CTRL+C to quit
db-1   |  done
db-1   | server started
db-1   | CREATE DATABASE
db-1   | 
db-1   | 
db-1   | /usr/local/bin/docker-entrypoint.sh: ignoring /docker-entrypoint-initdb.d/*
db-1   | 
db-1   | 2025-11-10 08:30:38.533 UTC [102] LOG:  received fast shutdown request
db-1   | waiting for server to shut down....2025-11-10 08:30:38.534 UTC [102] LOG:  aborting any active transactions
db-1   | 2025-11-10 08:30:38.537 UTC [102] LOG:  background worker "logical replication launcher" (PID 108) exited with exit code 1
db-1   | 2025-11-10 08:30:38.537 UTC [103] LOG:  shutting down
db-1   | 2025-11-10 08:30:38.537 UTC [103] LOG:  checkpoint starting: shutdown immediate
db-1   | 2025-11-10 08:30:38.555 UTC [103] LOG:  checkpoint complete: wrote 922 buffers (5.6%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.014 s, sync=0.003 s, total=0.018 s; sync files=301, longest=0.001 s, average=0.001 s; distance=4239 kB, estimate=4239 kB
db-1   | 2025-11-10 08:30:38.565 UTC [102] LOG:  database system is shut down
db-1   |  done
db-1   | server stopped
db-1   | 
db-1   | PostgreSQL init process complete; ready for start up.
db-1   | 
db-1   | 2025-11-10 08:30:38.673 UTC [1] LOG:  starting PostgreSQL 15.14 (Debian 15.14-1.pgdg13+1) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
db-1   | 2025-11-10 08:30:38.673 UTC [1] LOG:  listening on IPv4 address "0.0.0.0", port 5432
db-1   | 2025-11-10 08:30:38.673 UTC [1] LOG:  listening on IPv6 address "::", port 5432
db-1   | 2025-11-10 08:30:38.674 UTC [1] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
db-1   | 2025-11-10 08:30:38.679 UTC [118] LOG:  database system was shut down at 2025-11-10 08:30:38 UTC
db-1   | 2025-11-10 08:30:38.684 UTC [1] LOG:  database system is ready to accept connections

web-1 exited with code 137
db-1   | 2025-11-10 08:34:44.963 UTC [1] LOG:  received fast shutdown request
db-1   | 2025-11-10 08:34:44.963 UTC [1] LOG:  aborting any active transactions
db-1   | 2025-11-10 08:34:44.965 UTC [1] LOG:  background worker "logical replication launcher" (PID 121) exited with exit code 1
db-1   | 2025-11-10 08:34:44.966 UTC [116] LOG:  shutting down
db-1   | 2025-11-10 08:34:44.966 UTC [116] LOG:  checkpoint starting: shutdown immediate
db-1   | 2025-11-10 08:34:44.968 UTC [116] LOG:  checkpoint complete: wrote 44 buffers (0.3%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.001 s, sync=0.001 s, total=0.003 s; sync files=12, longest=0.001 s, average=0.001 s; distance=252 kB, estimate=252 kB
db-1   | 2025-11-10 08:34:44.976 UTC [1] LOG:  database system is shut down
db-1 exited with code 0
$ 
$ 