$ docker ps
CONTAINER ID   IMAGE                    COMMAND                  CREATED         STATUS         PORTS                                       NAMES
0f20681d8457   compose-playground-web   "python app.py"          9 seconds ago   Up 9 seconds   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   compose-playground-web-1
bbafe8f39441   postgres:15              "docker-entrypoint.s…"   9 seconds ago   Up 9 seconds   5432/tcp                                    compose-playground-db-1
$ 
$ docker network ls
NETWORK ID     NAME                         DRIVER    SCOPE
e6eae96826be   bridge                       bridge    local
8c7ddb6b3c8d   compose-playground_default   bridge    local
7b8df1dfb225   host                         host      local
7f86d8056f13   none                         null      local
$ 
$ docker exec -it 0f20681d8457 ping db
OCI runtime exec failed: exec failed: unable to start container process: exec: "ping": executable file not found in $PATH: unknown
$ docker exec -it 0f20681d8457 bash
root@0f20681d8457:/app# apt-get update && apt-get install -y iputils-ping dnsutils
Hit:1 http://deb.debian.org/debian trixie InRelease
Get:2 http://deb.debian.org/debian trixie-updates InRelease [47.3 kB]
Get:3 http://deb.debian.org/debian-security trixie-security InRelease [43.4 kB]
Get:4 http://deb.debian.org/debian trixie/main amd64 Packages [9669 kB]
Get:5 http://deb.debian.org/debian trixie-updates/main amd64 Packages [5412 B]
Get:6 http://deb.debian.org/debian-security trixie-security/main amd64 Packages [69.3 kB]
Fetched 9834 kB in 1s (14.0 MB/s)                          
Reading package lists... Done
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
Note, selecting 'bind9-dnsutils' instead of 'dnsutils'
The following additional packages will be installed:
  bind9-host bind9-libs krb5-locales libcom-err2 libedit2 libfstrm0 libgssapi-krb5-2 libidn2-0
  libjemalloc2 libjson-c5 libk5crypto3 libkeyutils1 libkrb5-3 libkrb5support0 liblmdb0
  libmaxminddb0 libnghttp2-14 libprotobuf-c1 libunistring5 liburcu8t64 libuv1t64 libxml2
  linux-sysctl-defaults
Suggested packages:
  krb5-doc krb5-user mmdb-bin
The following NEW packages will be installed:
  bind9-dnsutils bind9-host bind9-libs iputils-ping krb5-locales libcom-err2 libedit2 libfstrm0
  libgssapi-krb5-2 libidn2-0 libjemalloc2 libjson-c5 libk5crypto3 libkeyutils1 libkrb5-3
  libkrb5support0 liblmdb0 libmaxminddb0 libnghttp2-14 libprotobuf-c1 libunistring5 liburcu8t64
  libuv1t64 libxml2 linux-sysctl-defaults
0 upgraded, 25 newly installed, 0 to remove and 0 not upgraded.
Need to get 4348 kB of archives.
After this operation, 14.3 MB of additional disk space will be used.
Get:1 http://deb.debian.org/debian trixie/main amd64 libunistring5 amd64 1.3-2 [477 kB]
Get:2 http://deb.debian.org/debian trixie/main amd64 libidn2-0 amd64 2.3.8-2 [109 kB]
Get:3 http://deb.debian.org/debian trixie/main amd64 iputils-ping amd64 3:20240905-3 [51.2 kB]
Get:4 http://deb.debian.org/debian trixie/main amd64 linux-sysctl-defaults all 4.12 [5624 B]
Get:5 http://deb.debian.org/debian trixie/main amd64 libfstrm0 amd64 0.6.1-1+b3 [21.9 kB]
Get:6 http://deb.debian.org/debian trixie/main amd64 libkrb5support0 amd64 1.21.3-5 [33.0 kB]
Get:7 http://deb.debian.org/debian trixie/main amd64 libcom-err2 amd64 1.47.2-3+b3 [25.0 kB]
Get:8 http://deb.debian.org/debian trixie/main amd64 libk5crypto3 amd64 1.21.3-5 [81.5 kB]
Get:9 http://deb.debian.org/debian trixie/main amd64 libkeyutils1 amd64 1.6.3-6 [9456 B]
Get:10 http://deb.debian.org/debian trixie/main amd64 libkrb5-3 amd64 1.21.3-5 [326 kB]
Get:11 http://deb.debian.org/debian trixie/main amd64 libgssapi-krb5-2 amd64 1.21.3-5 [138 kB]
Get:12 http://deb.debian.org/debian trixie/main amd64 libjemalloc2 amd64 5.3.0-3 [274 kB]
Get:13 http://deb.debian.org/debian trixie/main amd64 libjson-c5 amd64 0.18+ds-1 [46.0 kB]
Get:14 http://deb.debian.org/debian trixie/main amd64 liblmdb0 amd64 0.9.31-1+b2 [45.2 kB]
Get:15 http://deb.debian.org/debian trixie/main amd64 libmaxminddb0 amd64 1.12.2-1 [25.8 kB]
Get:16 http://deb.debian.org/debian trixie/main amd64 libnghttp2-14 amd64 1.64.0-1.1 [76.0 kB]
Get:17 http://deb.debian.org/debian trixie/main amd64 libprotobuf-c1 amd64 1.5.1-1 [20.5 kB]
Get:18 http://deb.debian.org/debian trixie/main amd64 liburcu8t64 amd64 0.15.2-2 [76.3 kB]
Get:19 http://deb.debian.org/debian trixie/main amd64 libuv1t64 amd64 1.50.0-2 [154 kB]
Get:20 http://deb.debian.org/debian trixie/main amd64 libxml2 amd64 2.12.7+dfsg+really2.9.14-2.1+deb13u1 [698 kB]
Get:21 http://deb.debian.org/debian-security trixie-security/main amd64 bind9-libs amd64 1:9.20.15-1~deb13u1 [1238 kB]
Get:22 http://deb.debian.org/debian-security trixie-security/main amd64 bind9-host amd64 1:9.20.15-1~deb13u1 [55.4 kB]
Get:23 http://deb.debian.org/debian trixie/main amd64 libedit2 amd64 3.1-20250104-1 [93.8 kB]
Get:24 http://deb.debian.org/debian-security trixie-security/main amd64 bind9-dnsutils amd64 1:9.20.15-1~deb13u1 [165 kB]
Get:25 http://deb.debian.org/debian trixie/main amd64 krb5-locales all 1.21.3-5 [101 kB]
Fetched 4348 kB in 0s (40.0 MB/s)       
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 79, <STDIN> line 25.)
debconf: falling back to frontend: Readline
debconf: unable to initialize frontend: Readline
debconf: (Can't locate Term/ReadLine.pm in @INC (you may need to install the Term::ReadLine module) (@INC entries checked: /etc/perl /usr/local/lib/x86_64-linux-gnu/perl/5.40.1 /usr/local/share/perl/5.40.1 /usr/lib/x86_64-linux-gnu/perl5/5.40 /usr/share/perl5 /usr/lib/x86_64-linux-gnu/perl-base /usr/lib/x86_64-linux-gnu/perl/5.40 /usr/share/perl/5.40 /usr/local/lib/site_perl) at /usr/share/perl5/Debconf/FrontEnd/Readline.pm line 8, <STDIN> line 25.)
debconf: falling back to frontend: Teletype
Selecting previously unselected package libunistring5:amd64.
(Reading database ... 5644 files and directories currently installed.)
Preparing to unpack .../00-libunistring5_1.3-2_amd64.deb ...
Unpacking libunistring5:amd64 (1.3-2) ...
Selecting previously unselected package libidn2-0:amd64.
Preparing to unpack .../01-libidn2-0_2.3.8-2_amd64.deb ...
Unpacking libidn2-0:amd64 (2.3.8-2) ...
Selecting previously unselected package iputils-ping.
Preparing to unpack .../02-iputils-ping_3%3a20240905-3_amd64.deb ...
Unpacking iputils-ping (3:20240905-3) ...
Selecting previously unselected package linux-sysctl-defaults.
Preparing to unpack .../03-linux-sysctl-defaults_4.12_all.deb ...
Unpacking linux-sysctl-defaults (4.12) ...
Selecting previously unselected package libfstrm0:amd64.
Preparing to unpack .../04-libfstrm0_0.6.1-1+b3_amd64.deb ...
Unpacking libfstrm0:amd64 (0.6.1-1+b3) ...
Selecting previously unselected package libkrb5support0:amd64.
Preparing to unpack .../05-libkrb5support0_1.21.3-5_amd64.deb ...
Unpacking libkrb5support0:amd64 (1.21.3-5) ...
Selecting previously unselected package libcom-err2:amd64.
Preparing to unpack .../06-libcom-err2_1.47.2-3+b3_amd64.deb ...
Unpacking libcom-err2:amd64 (1.47.2-3+b3) ...
Selecting previously unselected package libk5crypto3:amd64.
Preparing to unpack .../07-libk5crypto3_1.21.3-5_amd64.deb ...
Unpacking libk5crypto3:amd64 (1.21.3-5) ...
Selecting previously unselected package libkeyutils1:amd64.
Preparing to unpack .../08-libkeyutils1_1.6.3-6_amd64.deb ...
Unpacking libkeyutils1:amd64 (1.6.3-6) ...
Selecting previously unselected package libkrb5-3:amd64.
Preparing to unpack .../09-libkrb5-3_1.21.3-5_amd64.deb ...
Unpacking libkrb5-3:amd64 (1.21.3-5) ...
Selecting previously unselected package libgssapi-krb5-2:amd64.
Preparing to unpack .../10-libgssapi-krb5-2_1.21.3-5_amd64.deb ...
Unpacking libgssapi-krb5-2:amd64 (1.21.3-5) ...
Selecting previously unselected package libjemalloc2:amd64.
Preparing to unpack .../11-libjemalloc2_5.3.0-3_amd64.deb ...
Unpacking libjemalloc2:amd64 (5.3.0-3) ...
Selecting previously unselected package libjson-c5:amd64.
Preparing to unpack .../12-libjson-c5_0.18+ds-1_amd64.deb ...
Unpacking libjson-c5:amd64 (0.18+ds-1) ...
Selecting previously unselected package liblmdb0:amd64.
Preparing to unpack .../13-liblmdb0_0.9.31-1+b2_amd64.deb ...
Unpacking liblmdb0:amd64 (0.9.31-1+b2) ...
Selecting previously unselected package libmaxminddb0:amd64.
Preparing to unpack .../14-libmaxminddb0_1.12.2-1_amd64.deb ...
Unpacking libmaxminddb0:amd64 (1.12.2-1) ...
Selecting previously unselected package libnghttp2-14:amd64.
Preparing to unpack .../15-libnghttp2-14_1.64.0-1.1_amd64.deb ...
Unpacking libnghttp2-14:amd64 (1.64.0-1.1) ...
Selecting previously unselected package libprotobuf-c1:amd64.
Preparing to unpack .../16-libprotobuf-c1_1.5.1-1_amd64.deb ...
Unpacking libprotobuf-c1:amd64 (1.5.1-1) ...
Selecting previously unselected package liburcu8t64:amd64.
Preparing to unpack .../17-liburcu8t64_0.15.2-2_amd64.deb ...
Unpacking liburcu8t64:amd64 (0.15.2-2) ...
Selecting previously unselected package libuv1t64:amd64.
Preparing to unpack .../18-libuv1t64_1.50.0-2_amd64.deb ...
Unpacking libuv1t64:amd64 (1.50.0-2) ...
Selecting previously unselected package libxml2:amd64.
Preparing to unpack .../19-libxml2_2.12.7+dfsg+really2.9.14-2.1+deb13u1_amd64.deb ...
Unpacking libxml2:amd64 (2.12.7+dfsg+really2.9.14-2.1+deb13u1) ...
Selecting previously unselected package bind9-libs:amd64.
Preparing to unpack .../20-bind9-libs_1%3a9.20.15-1~deb13u1_amd64.deb ...
Unpacking bind9-libs:amd64 (1:9.20.15-1~deb13u1) ...
Selecting previously unselected package bind9-host.
Preparing to unpack .../21-bind9-host_1%3a9.20.15-1~deb13u1_amd64.deb ...
Unpacking bind9-host (1:9.20.15-1~deb13u1) ...
Selecting previously unselected package libedit2:amd64.
Preparing to unpack .../22-libedit2_3.1-20250104-1_amd64.deb ...
Unpacking libedit2:amd64 (3.1-20250104-1) ...
Selecting previously unselected package bind9-dnsutils.
Preparing to unpack .../23-bind9-dnsutils_1%3a9.20.15-1~deb13u1_amd64.deb ...
Unpacking bind9-dnsutils (1:9.20.15-1~deb13u1) ...
Selecting previously unselected package krb5-locales.
Preparing to unpack .../24-krb5-locales_1.21.3-5_all.deb ...
Unpacking krb5-locales (1.21.3-5) ...
Setting up liblmdb0:amd64 (0.9.31-1+b2) ...
Setting up liburcu8t64:amd64 (0.15.2-2) ...
Setting up libkeyutils1:amd64 (1.6.3-6) ...
Setting up libmaxminddb0:amd64 (1.12.2-1) ...
Setting up libfstrm0:amd64 (0.6.1-1+b3) ...
Setting up libedit2:amd64 (3.1-20250104-1) ...
Setting up libuv1t64:amd64 (1.50.0-2) ...
Setting up libnghttp2-14:amd64 (1.64.0-1.1) ...
Setting up krb5-locales (1.21.3-5) ...
Setting up libcom-err2:amd64 (1.47.2-3+b3) ...
Setting up libjemalloc2:amd64 (5.3.0-3) ...
Setting up libprotobuf-c1:amd64 (1.5.1-1) ...
Setting up libkrb5support0:amd64 (1.21.3-5) ...
Setting up linux-sysctl-defaults (4.12) ...
Setting up libunistring5:amd64 (1.3-2) ...
Setting up libk5crypto3:amd64 (1.21.3-5) ...
Setting up libkrb5-3:amd64 (1.21.3-5) ...
Setting up libjson-c5:amd64 (0.18+ds-1) ...
Setting up libxml2:amd64 (2.12.7+dfsg+really2.9.14-2.1+deb13u1) ...
Setting up libidn2-0:amd64 (2.3.8-2) ...
Setting up libgssapi-krb5-2:amd64 (1.21.3-5) ...
Setting up iputils-ping (3:20240905-3) ...
Setting up bind9-libs:amd64 (1:9.20.15-1~deb13u1) ...
Setting up bind9-host (1:9.20.15-1~deb13u1) ...
Setting up bind9-dnsutils (1:9.20.15-1~deb13u1) ...
Processing triggers for libc-bin (2.41-12) ...
root@0f20681d8457:/app# ping db
PING db (172.17.0.2) 56(84) bytes of data.
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=1 ttl=64 time=0.095 ms
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=2 ttl=64 time=0.094 ms
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=3 ttl=64 time=0.097 ms
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=4 ttl=64 time=0.108 ms
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=5 ttl=64 time=0.086 ms
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=6 ttl=64 time=0.111 ms
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=7 ttl=64 time=0.087 ms
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=8 ttl=64 time=0.092 ms
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=9 ttl=64 time=0.100 ms
64 bytes from compose-playground-db-1.compose-playground_default (172.17.0.2): icmp_seq=10 ttl=64 time=0.095 ms
^C
--- db ping statistics ---
10 packets transmitted, 10 received, 0% packet loss, time 9253ms
rtt min/avg/max/mdev = 0.086/0.096/0.111/0.007 ms
root@0f20681d8457:/app# nslookup db
Server:         127.0.0.11
Address:        127.0.0.11#53

Non-authoritative answer:
Name:   db
Address: 172.17.0.2

root@0f20681d8457:/app# exit
exit
$ docker exec -it 0f20681d8457 nslookup db
Server:         127.0.0.11
Address:        127.0.0.11#53

Non-authoritative answer:
Name:   db
Address: 172.17.0.2

$ 
$ docker compose down
no configuration file provided: not found
$ cd compose-playground/
$ docker compose down
WARN[0000] /root/compose-playground/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 3/3
 ✔ Container compose-playground-web-1  Removed                                                10.2s 
 ✔ Container compose-playground-db-1   Removed                                                 0.2s 
 ✔ Network compose-playground_default  Removed                                                 0.2s 
$ docker ps
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker network ls
NETWORK ID     NAME      DRIVER    SCOPE
e6eae96826be   bridge    bridge    local
7b8df1dfb225   host      host      local
7f86d8056f13   none      null      local
$ docker compose up  
WARN[0000] /root/compose-playground/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 3/3
 ✔ Network compose-playground_default  Created                                                 0.1s 
 ✔ Container compose-playground-db-1   Created                                                 0.0s 
 ✔ Container compose-playground-web-1  Created                                                 0.0s 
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
web-1  |  * Serving Flask app 'app'
web-1  |  * Debug mode: off
web-1  | WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
web-1  |  * Running on all addresses (0.0.0.0)
web-1  |  * Running on http://127.0.0.1:5000
web-1  |  * Running on http://172.17.0.3:5000
web-1  | Press CTRL+C to quit
db-1   | waiting for server to start....2025-11-10 08:35:09.559 UTC [102] LOG:  starting PostgreSQL 15.14 (Debian 15.14-1.pgdg13+1) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
db-1   | 2025-11-10 08:35:09.560 UTC [102] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
db-1   | 2025-11-10 08:35:09.562 UTC [105] LOG:  database system was shut down at 2025-11-10 08:35:09 UTC
db-1   | 2025-11-10 08:35:09.566 UTC [102] LOG:  database system is ready to accept connections
db-1   |  done
db-1   | server started
db-1   | CREATE DATABASE
db-1   | 
db-1   | 
db-1   | /usr/local/bin/docker-entrypoint.sh: ignoring /docker-entrypoint-initdb.d/*
db-1   | 
db-1   | 2025-11-10 08:35:09.738 UTC [102] LOG:  received fast shutdown request
db-1   | waiting for server to shut down....2025-11-10 08:35:09.739 UTC [102] LOG:  aborting any active transactions
db-1   | 2025-11-10 08:35:09.741 UTC [102] LOG:  background worker "logical replication launcher" (PID 108) exited with exit code 1
db-1   | 2025-11-10 08:35:09.741 UTC [103] LOG:  shutting down
db-1   | 2025-11-10 08:35:09.741 UTC [103] LOG:  checkpoint starting: shutdown immediate
db-1   | 2025-11-10 08:35:09.769 UTC [103] LOG:  checkpoint complete: wrote 922 buffers (5.6%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.024 s, sync=0.003 s, total=0.028 s; sync files=301, longest=0.001 s, average=0.001 s; distance=4239 kB, estimate=4239 kB
db-1   | 2025-11-10 08:35:09.782 UTC [102] LOG:  database system is shut down
db-1   |  done
db-1   | server stopped
db-1   | 
db-1   | PostgreSQL init process complete; ready for start up.
db-1   | 
db-1   | 2025-11-10 08:35:09.857 UTC [1] LOG:  starting PostgreSQL 15.14 (Debian 15.14-1.pgdg13+1) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
db-1   | 2025-11-10 08:35:09.857 UTC [1] LOG:  listening on IPv4 address "0.0.0.0", port 5432
db-1   | 2025-11-10 08:35:09.857 UTC [1] LOG:  listening on IPv6 address "::", port 5432
db-1   | 2025-11-10 08:35:09.857 UTC [1] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
db-1   | 2025-11-10 08:35:09.860 UTC [118] LOG:  database system was shut down at 2025-11-10 08:35:09 UTC
db-1   | 2025-11-10 08:35:09.864 UTC [1] LOG:  database system is ready to accept connections
