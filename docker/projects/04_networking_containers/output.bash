$ docker images
REPOSITORY   TAG       IMAGE ID       CREATED         SIZE
nginx        latest    d261fd19cb63   33 hours ago    152MB
busybox      latest    08ef35a1c3f0   13 months ago   4.43MB
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker network ls
NETWORK ID     NAME      DRIVER    SCOPE
69d2a2babf1b   bridge    bridge    local
7b8df1dfb225   host      host      local
7f86d8056f13   none      null      local
$ 
$ ls
workspace
$ vi app.py
$ vi Dockerfile
$ docker build -t flask-redis-app .
[+] Building 42.7s (9/9) FINISHED                                                                                                                                         docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                0.0s
 => => transferring dockerfile: 153B                                                                                                                                                0.0s
 => [internal] load metadata for docker.io/library/python:3.9-slim                                                                                                                 30.9s
 => [internal] load .dockerignore                                                                                                                                                   0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [1/4] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                            4.8s
 => => resolve docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                            0.0s
 => => sha256:ea56f685404adf81680322f152d2cfec62115b30dda481c2c450078315beb508 251B / 251B                                                                                          0.1s
 => => sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b 10.36kB / 10.36kB                                                                                    0.0s
 => => sha256:dad5b29e3506c35e0fd222736f4d4ef25d21b219acdd73f7bb41d59996ca8e0d 1.74kB / 1.74kB                                                                                      0.0s
 => => sha256:085da638e1b8a449514c3fda83ff50a3bffae4418b050cfacd87e5722071f497 5.40kB / 5.40kB                                                                                      0.0s
 => => sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d 29.78MB / 29.78MB                                                                                    0.5s
 => => sha256:b3ec39b36ae8c03a3e09854de4ec4aa08381dfed84a9daa075048c2e3df3881d 1.29MB / 1.29MB                                                                                      0.1s
 => => sha256:fc74430849022d13b0d44b8969a953f842f59c6e9d1a0c2c83d710affa286c08 13.88MB / 13.88MB                                                                                    0.3s
 => => extracting sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d                                                                                           2.1s
 => => extracting sha256:b3ec39b36ae8c03a3e09854de4ec4aa08381dfed84a9daa075048c2e3df3881d                                                                                           0.2s
 => => extracting sha256:fc74430849022d13b0d44b8969a953f842f59c6e9d1a0c2c83d710affa286c08                                                                                           1.6s
 => => extracting sha256:ea56f685404adf81680322f152d2cfec62115b30dda481c2c450078315beb508                                                                                           0.0s
 => [internal] load build context                                                                                                                                                   0.0s
 => => transferring context: 347B                                                                                                                                                   0.0s
 => [2/4] WORKDIR /app                                                                                                                                                              0.1s
 => [3/4] COPY app.py .                                                                                                                                                             0.0s
 => [4/4] RUN pip install flask redis                                                                                                                                               6.4s
 => exporting to image                                                                                                                                                              0.4s 
 => => exporting layers                                                                                                                                                             0.3s 
 => => writing image sha256:1c8105dfc2fa49d6cab37864ad75a8d1ff13ec4b9ea5c949dbb4ce99f6ce8568                                                                                        0.0s 
 => => naming to docker.io/library/flask-redis-app                                                                                                                                  0.0s 
$                                                                                                                                                                                        
$ docker images                                                                                                                                                                          
REPOSITORY        TAG       IMAGE ID       CREATED         SIZE
flask-redis-app   latest    1c8105dfc2fa   5 seconds ago   137MB
nginx             latest    d261fd19cb63   33 hours ago    152MB
busybox           latest    08ef35a1c3f0   13 months ago   4.43MB
$ 
$ docker network create flasknet
71ee4a8a7801b1a1f89b26fa0c2afb96e3dcdb234ef45a80d1386a476678a6da
$ 
$ docker network ls
NETWORK ID     NAME       DRIVER    SCOPE
69d2a2babf1b   bridge     bridge    local
71ee4a8a7801   flasknet   bridge    local
7b8df1dfb225   host       host      local
7f86d8056f13   none       null      local
$ 
$ docker run -d --name redis --network flasknet redis
Unable to find image 'redis:latest' locally
latest: Pulling from library/redis
1adabd6b0d6b: Pull complete 
22506777a096: Pull complete 
5dec27664782: Pull complete 
2e60b18d70d8: Pull complete 
729797e636a7: Pull complete 
4f4fb700ef54: Pull complete 
6c981fc7c621: Pull complete 
Digest: sha256:5c7c0445ed86918cb9efb96d95a6bfc03ed2059fe2c5f02b4d74f477ffe47915
Status: Downloaded newer image for redis:latest
1e39a29ce2e44c6c959808e15f93f8599d4c437488b6b6d4689188ba8da8a1da
$ 
$ docker images
REPOSITORY        TAG       IMAGE ID       CREATED              SIZE
flask-redis-app   latest    1c8105dfc2fa   About a minute ago   137MB
nginx             latest    d261fd19cb63   33 hours ago         152MB
redis             latest    017b1c12abf9   37 hours ago         137MB
busybox           latest    08ef35a1c3f0   13 months ago        4.43MB
$ docker ps   
CONTAINER ID   IMAGE     COMMAND                  CREATED          STATUS          PORTS      NAMES
1e39a29ce2e4   redis     "docker-entrypoint.s…"   11 seconds ago   Up 10 seconds   6379/tcp   redis
$ 
$ docker run -d --name flask-app --network flasknet -p 5000:5000 flask-redis-app
6e71c55a91aeeda89f441cf5b9d2a9b84bee9ad069474fb15eaaf4ce9a24aa1a
$ 
$ docker ps
CONTAINER ID   IMAGE             COMMAND                  CREATED          STATUS          PORTS                                       NAMES
6e71c55a91ae   flask-redis-app   "python app.py"          5 seconds ago    Up 4 seconds    0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   flask-app
1e39a29ce2e4   redis             "docker-entrypoint.s…"   42 seconds ago   Up 41 seconds   6379/tcp                                    redis
$ 
$ curl http://localhost:5000
Hello! This page has been visited 1 times.$ 
$ 
$ curl http://localhost:5000
Hello! This page has been visited 2 times.$ 
$ 
$ docker exec -it flask-app sh
# cat /etc/resolv.conf
# Generated by Docker Engine.
# This file can be edited; Docker Engine will not make further changes once it
# has been modified.

nameserver 127.0.0.11
options ndots:0

# Based on host file: '/etc/resolv.conf' (internal resolver)
# ExtServers: [172.16.4.1]
# Overrides: []
# Option ndots from: host
# ping redis^[[C
sh: 2: ping: not found
# ping redis
sh: 3: ping: not found
# wget redis
sh: 4: wget: not found
# apt update && apt install -y dnsutils^[[C
Hit:1 http://deb.debian.org/debian trixie InRelease
Get:2 http://deb.debian.org/debian trixie-updates InRelease [47.3 kB]
Get:3 http://deb.debian.org/debian-security trixie-security InRelease [43.4 kB]
Get:4 http://deb.debian.org/debian trixie/main amd64 Packages [9669 kB]
Get:5 http://deb.debian.org/debian trixie-updates/main amd64 Packages [5412 B]
Get:6 http://deb.debian.org/debian-security trixie-security/main amd64 Packages [69.2 kB]
Fetched 9834 kB in 1s (8907 kB/s)                          
All packages are up to date.    
Error: Unable to locate package dnsutils
# apt update && apt install -y dnsutils
Hit:1 http://deb.debian.org/debian trixie InRelease
Hit:2 http://deb.debian.org/debian trixie-updates InRelease
Hit:3 http://deb.debian.org/debian-security trixie-security InRelease
All packages are up to date.    
Note, selecting 'bind9-dnsutils' instead of 'dnsutils'
Installing:
  bind9-dnsutils

Installing dependencies:
  bind9-host  krb5-locales  libedit2   libgssapi-krb5-2  libjemalloc2  libk5crypto3  libkrb5-3        liblmdb0       libnghttp2-14   libunistring5  libuv1t64
  bind9-libs  libcom-err2   libfstrm0  libidn2-0         libjson-c5    libkeyutils1  libkrb5support0  libmaxminddb0  libprotobuf-c1  liburcu8t64    libxml2

Suggested packages:
  krb5-doc  krb5-user  mmdb-bin

Summary:
  Upgrading: 0, Installing: 23, Removing: 0, Not Upgrading: 0
  Download size: 4291 kB
  Space needed: 14.1 MB / 730 GB available

Get:1 http://deb.debian.org/debian trixie/main amd64 libfstrm0 amd64 0.6.1-1+b3 [21.9 kB]
Get:2 http://deb.debian.org/debian trixie/main amd64 libkrb5support0 amd64 1.21.3-5 [33.0 kB]
Get:3 http://deb.debian.org/debian trixie/main amd64 libcom-err2 amd64 1.47.2-3+b3 [25.0 kB]
Get:4 http://deb.debian.org/debian trixie/main amd64 libk5crypto3 amd64 1.21.3-5 [81.5 kB]
Get:5 http://deb.debian.org/debian trixie/main amd64 libkeyutils1 amd64 1.6.3-6 [9456 B]
Get:6 http://deb.debian.org/debian trixie/main amd64 libkrb5-3 amd64 1.21.3-5 [326 kB]
Get:7 http://deb.debian.org/debian trixie/main amd64 libgssapi-krb5-2 amd64 1.21.3-5 [138 kB]
Get:8 http://deb.debian.org/debian trixie/main amd64 libjemalloc2 amd64 5.3.0-3 [274 kB]
Get:9 http://deb.debian.org/debian trixie/main amd64 libjson-c5 amd64 0.18+ds-1 [46.0 kB]
Get:10 http://deb.debian.org/debian trixie/main amd64 liblmdb0 amd64 0.9.31-1+b2 [45.2 kB]
Get:11 http://deb.debian.org/debian trixie/main amd64 libmaxminddb0 amd64 1.12.2-1 [25.8 kB]
Get:12 http://deb.debian.org/debian trixie/main amd64 libnghttp2-14 amd64 1.64.0-1.1 [76.0 kB]
Get:13 http://deb.debian.org/debian trixie/main amd64 libprotobuf-c1 amd64 1.5.1-1 [20.5 kB]
Get:14 http://deb.debian.org/debian trixie/main amd64 liburcu8t64 amd64 0.15.2-2 [76.3 kB]
Get:15 http://deb.debian.org/debian trixie/main amd64 libuv1t64 amd64 1.50.0-2 [154 kB]
Get:16 http://deb.debian.org/debian trixie/main amd64 libxml2 amd64 2.12.7+dfsg+really2.9.14-2.1+deb13u1 [698 kB]
Get:17 http://deb.debian.org/debian-security trixie-security/main amd64 bind9-libs amd64 1:9.20.15-1~deb13u1 [1238 kB]
Get:18 http://deb.debian.org/debian trixie/main amd64 libunistring5 amd64 1.3-2 [477 kB]
Get:19 http://deb.debian.org/debian trixie/main amd64 libidn2-0 amd64 2.3.8-2 [109 kB]
Get:20 http://deb.debian.org/debian-security trixie-security/main amd64 bind9-host amd64 1:9.20.15-1~deb13u1 [55.4 kB]
Get:21 http://deb.debian.org/debian trixie/main amd64 libedit2 amd64 3.1-20250104-1 [93.8 kB]
Get:22 http://deb.debian.org/debian-security trixie-security/main amd64 bind9-dnsutils amd64 1:9.20.15-1~deb13u1 [165 kB]
Get:23 http://deb.debian.org/debian trixie/main amd64 krb5-locales all 1.21.3-5 [101 kB]
Fetched 4291 kB in 0s (33.2 MB/s)
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 79, <STDIN> line 23.)
debconf: falling back to frontend: Readline
debconf: unable to initialize frontend: Readline
debconf: (Can't locate Term/ReadLine.pm in @INC (you may need to install the Term::ReadLine module) (@INC entries checked: /etc/perl /usr/local/lib/x86_64-linux-gnu/perl/5.40.1 /usr/local/share/perl/5.40.1 /usr/lib/x86_64-linux-gnu/perl5/5.40 /usr/share/perl5 /usr/lib/x86_64-linux-gnu/perl-base /usr/lib/x86_64-linux-gnu/perl/5.40 /usr/share/perl/5.40 /usr/local/lib/site_perl) at /usr/share/perl5/Debconf/FrontEnd/Readline.pm line 8, <STDIN> line 23.)
debconf: falling back to frontend: Teletype
Selecting previously unselected package libfstrm0:amd64.
(Reading database ... 5644 files and directories currently installed.)
Preparing to unpack .../00-libfstrm0_0.6.1-1+b3_amd64.deb ...
Unpacking libfstrm0:amd64 (0.6.1-1+b3) ...
Selecting previously unselected package libkrb5support0:amd64.
Preparing to unpack .../01-libkrb5support0_1.21.3-5_amd64.deb ...
Unpacking libkrb5support0:amd64 (1.21.3-5) ...
Selecting previously unselected package libcom-err2:amd64.
Preparing to unpack .../02-libcom-err2_1.47.2-3+b3_amd64.deb ...
Unpacking libcom-err2:amd64 (1.47.2-3+b3) ...
Selecting previously unselected package libk5crypto3:amd64.
Preparing to unpack .../03-libk5crypto3_1.21.3-5_amd64.deb ...
Unpacking libk5crypto3:amd64 (1.21.3-5) ...
Selecting previously unselected package libkeyutils1:amd64.
Preparing to unpack .../04-libkeyutils1_1.6.3-6_amd64.deb ...
Unpacking libkeyutils1:amd64 (1.6.3-6) ...
Selecting previously unselected package libkrb5-3:amd64.
Preparing to unpack .../05-libkrb5-3_1.21.3-5_amd64.deb ...
Unpacking libkrb5-3:amd64 (1.21.3-5) ...
Selecting previously unselected package libgssapi-krb5-2:amd64.
Preparing to unpack .../06-libgssapi-krb5-2_1.21.3-5_amd64.deb ...
Unpacking libgssapi-krb5-2:amd64 (1.21.3-5) ...
Selecting previously unselected package libjemalloc2:amd64.
Preparing to unpack .../07-libjemalloc2_5.3.0-3_amd64.deb ...
Unpacking libjemalloc2:amd64 (5.3.0-3) ...
Selecting previously unselected package libjson-c5:amd64.
Preparing to unpack .../08-libjson-c5_0.18+ds-1_amd64.deb ...
Unpacking libjson-c5:amd64 (0.18+ds-1) ...
Selecting previously unselected package liblmdb0:amd64.
Preparing to unpack .../09-liblmdb0_0.9.31-1+b2_amd64.deb ...
Unpacking liblmdb0:amd64 (0.9.31-1+b2) ...
Selecting previously unselected package libmaxminddb0:amd64.
Preparing to unpack .../10-libmaxminddb0_1.12.2-1_amd64.deb ...
Unpacking libmaxminddb0:amd64 (1.12.2-1) ...
Selecting previously unselected package libnghttp2-14:amd64.
Preparing to unpack .../11-libnghttp2-14_1.64.0-1.1_amd64.deb ...
Unpacking libnghttp2-14:amd64 (1.64.0-1.1) ...
Selecting previously unselected package libprotobuf-c1:amd64.
Preparing to unpack .../12-libprotobuf-c1_1.5.1-1_amd64.deb ...
Unpacking libprotobuf-c1:amd64 (1.5.1-1) ...
Selecting previously unselected package liburcu8t64:amd64.
Preparing to unpack .../13-liburcu8t64_0.15.2-2_amd64.deb ...
Unpacking liburcu8t64:amd64 (0.15.2-2) ...
Selecting previously unselected package libuv1t64:amd64.
Preparing to unpack .../14-libuv1t64_1.50.0-2_amd64.deb ...
Unpacking libuv1t64:amd64 (1.50.0-2) ...
Selecting previously unselected package libxml2:amd64.
Preparing to unpack .../15-libxml2_2.12.7+dfsg+really2.9.14-2.1+deb13u1_amd64.deb ...
Unpacking libxml2:amd64 (2.12.7+dfsg+really2.9.14-2.1+deb13u1) ...
Selecting previously unselected package bind9-libs:amd64.
Preparing to unpack .../16-bind9-libs_1%3a9.20.15-1~deb13u1_amd64.deb ...
Unpacking bind9-libs:amd64 (1:9.20.15-1~deb13u1) ...
Selecting previously unselected package libunistring5:amd64.
Preparing to unpack .../17-libunistring5_1.3-2_amd64.deb ...
Unpacking libunistring5:amd64 (1.3-2) ...
Selecting previously unselected package libidn2-0:amd64.
Preparing to unpack .../18-libidn2-0_2.3.8-2_amd64.deb ...
Unpacking libidn2-0:amd64 (2.3.8-2) ...
Selecting previously unselected package bind9-host.
Preparing to unpack .../19-bind9-host_1%3a9.20.15-1~deb13u1_amd64.deb ...
Unpacking bind9-host (1:9.20.15-1~deb13u1) ...
Selecting previously unselected package libedit2:amd64.
Preparing to unpack .../20-libedit2_3.1-20250104-1_amd64.deb ...
Unpacking libedit2:amd64 (3.1-20250104-1) ...
Selecting previously unselected package bind9-dnsutils.
Preparing to unpack .../21-bind9-dnsutils_1%3a9.20.15-1~deb13u1_amd64.deb ...
Unpacking bind9-dnsutils (1:9.20.15-1~deb13u1) ...
Selecting previously unselected package krb5-locales.
Preparing to unpack .../22-krb5-locales_1.21.3-5_all.deb ...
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
Setting up libunistring5:amd64 (1.3-2) ...
Setting up libk5crypto3:amd64 (1.21.3-5) ...
Setting up libkrb5-3:amd64 (1.21.3-5) ...
Setting up libjson-c5:amd64 (0.18+ds-1) ...
Setting up libxml2:amd64 (2.12.7+dfsg+really2.9.14-2.1+deb13u1) ...
Setting up libidn2-0:amd64 (2.3.8-2) ...
Setting up libgssapi-krb5-2:amd64 (1.21.3-5) ...
Setting up bind9-libs:amd64 (1:9.20.15-1~deb13u1) ...
Setting up bind9-host (1:9.20.15-1~deb13u1) ...
Setting up bind9-dnsutils (1:9.20.15-1~deb13u1) ...
Processing triggers for libc-bin (2.41-12) ...
# nslookup redis
Server:         127.0.0.11
Address:        127.0.0.11#53

Non-authoritative answer:
Name:   redis
Address: 172.17.0.2

# exit
$
$ 
$ docker network inspect flasknet
[
    {
        "Name": "flasknet",
        "Id": "71ee4a8a7801b1a1f89b26fa0c2afb96e3dcdb234ef45a80d1386a476678a6da",
        "Created": "2025-11-05T13:13:59.239231857Z",
        "Scope": "local",
        "Driver": "bridge",
        "EnableIPv6": false,
        "IPAM": {
            "Driver": "default",
            "Options": {},
            "Config": [
                {
                    "Subnet": "172.17.0.0/16",
                    "Gateway": "172.17.0.1"
                }
            ]
        },
        "Internal": false,
        "Attachable": false,
        "Ingress": false,
        "ConfigFrom": {
            "Network": ""
        },
        "ConfigOnly": false,
        "Containers": {
            "1e39a29ce2e44c6c959808e15f93f8599d4c437488b6b6d4689188ba8da8a1da": {
                "Name": "redis",
                "EndpointID": "48b7d1dddfd6012f0aafb5e0a7b3939274f0bd3bee98efed083e8a52a1c3fefe",
                "MacAddress": "02:42:ac:11:00:02",
                "IPv4Address": "172.17.0.2/16",
                "IPv6Address": ""
            },
            "6e71c55a91aeeda89f441cf5b9d2a9b84bee9ad069474fb15eaaf4ce9a24aa1a": {
                "Name": "flask-app",
                "EndpointID": "b0744c4545724b2bc1c7bca774d9f4409603f9c35b401a58e2133f8c0cf5aac1",
                "MacAddress": "02:42:ac:11:00:03",
                "IPv4Address": "172.17.0.3/16",
                "IPv6Address": ""
            }
        },
        "Options": {},
        "Labels": {}
    }
]
$ 
$ 