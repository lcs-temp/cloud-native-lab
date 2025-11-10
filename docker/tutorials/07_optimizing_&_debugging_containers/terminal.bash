$ vi Dockerfile.unoptimized
$ 
$ cat Dockerfile.unoptimized 
# Dockerfile.unoptimized
FROM python:3.9
WORKDIR /app
COPY . .
RUN apt-get update && apt-get install -y curl vim
RUN pip install flask psycopg2-binary
CMD ["python", "-c", "print('Running...')"]

$ docker build -t flask-fat -f Dockerfile.unoptimized .
[+] Building 74.5s (10/10) FINISHED                                                                                                                                       docker:default
 => [internal] load build definition from Dockerfile.unoptimized                                                                                                                    0.0s
 => => transferring dockerfile: 247B                                                                                                                                                0.0s
 => [internal] load metadata for docker.io/library/python:3.9                                                                                                                      31.9s
 => [internal] load .dockerignore                                                                                                                                                   0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [1/5] FROM docker.io/library/python:3.9@sha256:da5aee29682d12a6649f51c8d6f15b87deb3e6c524b923c41d0cb3304d07c913                                                                27.6s
 => => resolve docker.io/library/python:3.9@sha256:da5aee29682d12a6649f51c8d6f15b87deb3e6c524b923c41d0cb3304d07c913                                                                 0.0s
 => => sha256:da5aee29682d12a6649f51c8d6f15b87deb3e6c524b923c41d0cb3304d07c913 10.30kB / 10.30kB                                                                                    0.0s
 => => sha256:d6ca7d9522a172c424721d3509ee12079f7864a742b6adf1eeb66b6c405307ee 2.32kB / 2.32kB                                                                                      0.0s
 => => sha256:bcd3da5974912584a81ed86fd944ab5fba9093ff1c9a0b0ed18349f9a69e4762 6.23kB / 6.23kB                                                                                      0.0s
 => => sha256:795dbedde24d2c72dafd2b71fe36643552e56859c0e29cdb095ed54b825fbaa2 49.28MB / 49.28MB                                                                                    1.7s
 => => sha256:89d573bf42b377ce6a5a0451c15388849686fa4058efd68999f3b014daeb5b55 25.62MB / 25.62MB                                                                                    1.6s
 => => sha256:26dfe2fac1c486e9aaf41d1028ed30be2c442aa84af44462bc7bac8c148ffb13 67.78MB / 67.78MB                                                                                    3.3s
 => => sha256:79d5bd8a8d262418bf22e705535ce38c6789dc72e319d76b30aafa5c331b6924 235.93MB / 235.93MB                                                                                 10.8s
 => => sha256:081ccf923272c30c6072c6ff1617d9072e03ab2a90a431951d325d45e296962b 6.10MB / 6.10MB                                                                                      2.5s
 => => extracting sha256:795dbedde24d2c72dafd2b71fe36643552e56859c0e29cdb095ed54b825fbaa2                                                                                           3.6s
 => => sha256:c9723aa529b03c40e66d0aee927a410b4719528ab865af6e0bac1b7c9b10829e 20.37MB / 20.37MB                                                                                    3.8s
 => => sha256:91c91c91f1d23f4edf4280a8fe935f14340fec43a7a3576149a7cffcf70c2f9b 250B / 250B                                                                                          4.0s
 => => extracting sha256:89d573bf42b377ce6a5a0451c15388849686fa4058efd68999f3b014daeb5b55                                                                                           1.3s
 => => extracting sha256:26dfe2fac1c486e9aaf41d1028ed30be2c442aa84af44462bc7bac8c148ffb13                                                                                           4.9s
 => => extracting sha256:79d5bd8a8d262418bf22e705535ce38c6789dc72e319d76b30aafa5c331b6924                                                                                          12.6s
 => => extracting sha256:081ccf923272c30c6072c6ff1617d9072e03ab2a90a431951d325d45e296962b                                                                                           0.6s
 => => extracting sha256:c9723aa529b03c40e66d0aee927a410b4719528ab865af6e0bac1b7c9b10829e                                                                                           1.6s
 => => extracting sha256:91c91c91f1d23f4edf4280a8fe935f14340fec43a7a3576149a7cffcf70c2f9b                                                                                           0.0s
 => [internal] load build context                                                                                                                                                   0.0s
 => => transferring context: 20.50kB                                                                                                                                                0.0s
 => [2/5] WORKDIR /app                                                                                                                                                              0.4s
 => [3/5] COPY . .                                                                                                                                                                  0.1s
 => [4/5] RUN apt-get update && apt-get install -y curl vim                                                                                                                         7.6s
 => [5/5] RUN pip install flask psycopg2-binary                                                                                                                                     6.1s 
 => exporting to image                                                                                                                                                              0.7s 
 => => exporting layers                                                                                                                                                             0.7s 
 => => writing image sha256:a89926096ffe414d215544dc41ecf5e2a271340c19ddb9cb79bf7dc67d3b5c20                                                                                        0.0s 
 => => naming to docker.io/library/flask-fat                                                                                                                                        0.0s 
$ docker images | grep flask-fat                                                                                                                                                         
flask-fat    latest    a89926096ffe   8 seconds ago   1.19GB
$ vi Dockerfile.slim
$ cat Dockerfile.slim 
# Dockerfile.slim
FROM python:3.9 AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user flask psycopg2-binary

FROM python:3.9-slim
WORKDIR /app
COPY --from=builder /root/.local /root/.local
ENV PATH=/root/.local/bin:$PATH
CMD ["python", "-c", "print('Slim build running...')"]

$ docker build -t flask-slim -f Dockerfile.slim .
[+] Building 0.9s (10/12)                                                                                                                                                 docker:default
 => [internal] load build definition from Dockerfile.slim                                                                                                                           0.0s
 => => transferring dockerfile: 340B                                                                                                                                                0.0s
 => [internal] load metadata for docker.io/library/python:3.9-slim                                                                                                                  0.8s
 => [internal] load metadata for docker.io/library/python:3.9                                                                                                                       0.8s
 => [internal] load .dockerignore                                                                                                                                                   0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [builder 1/4] FROM docker.io/library/python:3.9@sha256:da5aee29682d12a6649f51c8d6f15b87deb3e6c524b923c41d0cb3304d07c913                                                         0.0s
 => [stage-1 1/3] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                    0.0s
 => [internal] load build context                                                                                                                                                   0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => CACHED [stage-1 2/3] WORKDIR /app                                                                                                                                               0.0s
 => CACHED [builder 2/4] WORKDIR /app                                                                                                                                               0.0s
 => ERROR [builder 3/4] COPY requirements.txt .                                                                                                                                     0.0s
------
 > [builder 3/4] COPY requirements.txt .:
------
Dockerfile.slim:4
--------------------
   2 |     FROM python:3.9 AS builder
   3 |     WORKDIR /app
   4 | >>> COPY requirements.txt .
   5 |     RUN pip install --user flask psycopg2-binary
   6 |     
--------------------
ERROR: failed to solve: failed to compute cache key: failed to calculate checksum of ref 9405f3de-e621-4eda-8231-c95031211014::8tjt4f4u5ihn3mnuubd7ipc36: "/requirements.txt": not found
$ 
$ echo "flask==2.3.3
psycopg2-binary==2.9.9" > requirements.txt
$ cat requirements.txt 
flask==2.3.3
psycopg2-binary==2.9.9
$ docker build -t flask-slim -f Dockerfile.slim .
[+] Building 37.4s (13/13) FINISHED                                                                                                                                       docker:default
 => [internal] load build definition from Dockerfile.slim                                                                                                                           0.0s
 => => transferring dockerfile: 340B                                                                                                                                                0.0s
 => [internal] load metadata for docker.io/library/python:3.9-slim                                                                                                                 30.8s
 => [internal] load metadata for docker.io/library/python:3.9                                                                                                                      30.8s
 => [internal] load .dockerignore                                                                                                                                                   0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [builder 1/4] FROM docker.io/library/python:3.9@sha256:da5aee29682d12a6649f51c8d6f15b87deb3e6c524b923c41d0cb3304d07c913                                                         0.0s
 => [stage-1 1/3] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                    0.0s
 => [internal] load build context                                                                                                                                                   0.0s
 => => transferring context: 79B                                                                                                                                                    0.0s
 => CACHED [builder 2/4] WORKDIR /app                                                                                                                                               0.0s
 => CACHED [stage-1 2/3] WORKDIR /app                                                                                                                                               0.0s
 => [builder 3/4] COPY requirements.txt .                                                                                                                                           0.0s
 => [builder 4/4] RUN pip install --user flask psycopg2-binary                                                                                                                      6.0s
 => [stage-1 3/3] COPY --from=builder /root/.local /root/.local                                                                                                                     0.3s 
 => exporting to image                                                                                                                                                              0.2s 
 => => exporting layers                                                                                                                                                             0.1s 
 => => writing image sha256:63ba214dabd8ce26d2a62de310ab5d0f5fa9e9ebed05a1c4a4d1f9814d1f1bf5                                                                                        0.0s 
 => => naming to docker.io/library/flask-slim                                                                                                                                       0.0s 
$ docker images | grep flask                                                                                                                                                             
flask-slim   latest    63ba214dabd8   3 seconds ago   138MB
flask-fat    latest    a89926096ffe   3 minutes ago   1.19GB
$ 
$ docker history flask-fat
IMAGE          CREATED         CREATED BY                                      SIZE      COMMENT
a89926096ffe   3 minutes ago   CMD ["python" "-c" "print('Running...')"]       0B        buildkit.dockerfile.v0
<missing>      3 minutes ago   RUN /bin/sh -c pip install flask psycopg2-bi…   27.3MB    buildkit.dockerfile.v0
<missing>      3 minutes ago   RUN /bin/sh -c apt-get update && apt-get ins…   68MB      buildkit.dockerfile.v0
<missing>      3 minutes ago   COPY . . # buildkit                             18.8kB    buildkit.dockerfile.v0
<missing>      3 minutes ago   WORKDIR /app                                    0B        buildkit.dockerfile.v0
<missing>      9 days ago      CMD ["python3"]                                 0B        buildkit.dockerfile.v0
<missing>      9 days ago      RUN /bin/sh -c set -eux;  for src in idle3 p…   36B       buildkit.dockerfile.v0
<missing>      9 days ago      RUN /bin/sh -c set -eux;   wget -O python.ta…   53.5MB    buildkit.dockerfile.v0
<missing>      9 days ago      ENV PYTHON_SHA256=00e07d7c0f2f0cc002432d1ee8…   0B        buildkit.dockerfile.v0
<missing>      9 days ago      ENV PYTHON_VERSION=3.9.25                       0B        buildkit.dockerfile.v0
<missing>      9 days ago      ENV GPG_KEY=E3FF2839C048B25C084DEBE9B26995E3…   0B        buildkit.dockerfile.v0
<missing>      9 days ago      RUN /bin/sh -c set -eux;  apt-get update;  a…   17.9MB    buildkit.dockerfile.v0
<missing>      9 days ago      ENV LANG=C.UTF-8                                0B        buildkit.dockerfile.v0
<missing>      9 days ago      ENV PATH=/usr/local/bin:/usr/local/sbin:/usr…   0B        buildkit.dockerfile.v0
<missing>      21 months ago   RUN /bin/sh -c set -ex;  apt-get update;  ap…   656MB     buildkit.dockerfile.v0
<missing>      21 months ago   RUN /bin/sh -c set -eux;  apt-get update;  a…   185MB     buildkit.dockerfile.v0
<missing>      21 months ago   RUN /bin/sh -c set -eux;  apt-get update;  a…   60.2MB    buildkit.dockerfile.v0
<missing>      21 months ago   # debian.sh --arch 'amd64' out/ 'trixie' '@1…   120MB     debuerreotype 0.16
$ 
$ docker history flask-slim
IMAGE          CREATED          CREATED BY                                      SIZE      COMMENT
63ba214dabd8   24 seconds ago   CMD ["python" "-c" "print('Slim build runnin…   0B        buildkit.dockerfile.v0
<missing>      24 seconds ago   ENV PATH=/root/.local/bin:/usr/local/bin:/us…   0B        buildkit.dockerfile.v0
<missing>      24 seconds ago   COPY /root/.local /root/.local # buildkit       15.6MB    buildkit.dockerfile.v0
<missing>      21 minutes ago   WORKDIR /app                                    0B        buildkit.dockerfile.v0
<missing>      9 days ago       CMD ["python3"]                                 0B        buildkit.dockerfile.v0
<missing>      9 days ago       RUN /bin/sh -c set -eux;  for src in idle3 p…   36B       buildkit.dockerfile.v0
<missing>      9 days ago       RUN /bin/sh -c set -eux;   savedAptMark="$(a…   39.5MB    buildkit.dockerfile.v0
<missing>      9 days ago       ENV PYTHON_SHA256=00e07d7c0f2f0cc002432d1ee8…   0B        buildkit.dockerfile.v0
<missing>      9 days ago       ENV PYTHON_VERSION=3.9.25                       0B        buildkit.dockerfile.v0
<missing>      9 days ago       ENV GPG_KEY=E3FF2839C048B25C084DEBE9B26995E3…   0B        buildkit.dockerfile.v0
<missing>      9 days ago       RUN /bin/sh -c set -eux;  apt-get update;  a…   3.81MB    buildkit.dockerfile.v0
<missing>      9 days ago       ENV LANG=C.UTF-8                                0B        buildkit.dockerfile.v0
<missing>      9 days ago       ENV PATH=/usr/local/bin:/usr/local/sbin:/usr…   0B        buildkit.dockerfile.v0
<missing>      3 weeks ago      # debian.sh --arch 'amd64' out/ 'trixie' '@1…   78.6MB    debuerreotype 0.16
$ 
$ docker run --name failbox -d alpine sh -c "sleep 2 && exit 1"
Unable to find image 'alpine:latest' locally
latest: Pulling from library/alpine
2d35ebdb57d9: Pull complete 
Digest: sha256:4b7ce07002c69e8f3d704a9c5d6fd3053be500b7f1c69fc0d80990c2ad8dd412
Status: Downloaded newer image for alpine:latest
2aac35bc9d40152a14a35233234ca552fac6120ef37008d96a0d7f2c33504b2c
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND                  CREATED          STATUS                     PORTS     NAMES
2aac35bc9d40   alpine    "sh -c 'sleep 2 && e…"   10 seconds ago   Exited (1) 7 seconds ago             failbox
$ 
$ docker logs failbox
$ docker logs failbox
$ docker logs failbox
$ 
$ 
$ docker run -d --name debugbox alpine sleep 1000
17c51c4fc8e9fe81416eea64a1db4e508571f39d0dedb1d6f4c1d0a467122a95
$ docker exec -it debugbox sh
/ # echo "Inside container"
Inside container
/ # ls /
bin    dev    etc    home   lib    media  mnt    opt    proc   root   run    sbin   srv    sys    tmp    usr    var
/ # cat /etc/os-release
NAME="Alpine Linux"
ID=alpine
VERSION_ID=3.22.2
PRETTY_NAME="Alpine Linux v3.22"
HOME_URL="https://alpinelinux.org/"
BUG_REPORT_URL="https://gitlab.alpinelinux.org/alpine/aports/-/issues"
/ # exit
$ 
$ docker inspect debugbox | grep -i env
            "Env": [
$ 
$ 
$ docker system df
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          3         1         1.333GB   1.325GB (99%)
Containers      2         1         54B       0B (0%)
Local Volumes   1         0         48.12MB   48.12MB (100%)
Build Cache     29        0         54.57MB   54.57MB
$ 
$ docker system prune
WARNING! This will remove:
  - all stopped containers
  - all networks not used by at least one container
  - all dangling images
  - unused build cache

Are you sure you want to continue? [y/N] y
Deleted Containers:
2aac35bc9d40152a14a35233234ca552fac6120ef37008d96a0d7f2c33504b2c

Deleted build cache objects:
1efzgst6h1xeqf1qdsxqvousu
jwv5pn8sxuubmc8mh22i7klbt
ni0pzvxzsgyqe657es057fckk
3i5j1vnaqr8rrid49ifvoa8uq
k2uxkvoo1ez3zjyiay7rre018
jf9x3dvy4o04q3p13kv2qisdz
4fw79a2o56fx4mf1vf10y0u9o
lur1n013xuujqw7m5hyae0cys
mwc3hehzaj1t8rmo3ofd6ttge
bgu91tnaoujmpop494fvl1ocu
44riywlyn6gtne3qwesc4trx5
uljsum2aeqjkvb6s39ubfcm7i

Total reclaimed space: 54.57MB
$ docker system prune -a
WARNING! This will remove:
  - all stopped containers
  - all networks not used by at least one container
  - all images without at least one container associated to them
  - all build cache

Are you sure you want to continue? [y/N] y
Deleted Images:
untagged: flask-fat:latest
deleted: sha256:a89926096ffe414d215544dc41ecf5e2a271340c19ddb9cb79bf7dc67d3b5c20
untagged: flask-slim:latest
deleted: sha256:63ba214dabd8ce26d2a62de310ab5d0f5fa9e9ebed05a1c4a4d1f9814d1f1bf5

Deleted build cache objects:
iyu8p3lb8r4mmykv3uc6iuk4f
rxb4lq4132ku9yd4t99fhobio
m5q5v4a90cv9lvpn0wwrlqbin
hg80xg769n6urja9448j5u57z
dpx2ip4qy3q5hdpfkbhtknwnl
ryq3vq3tagseq7i1g3i06p748
9twh9r4mz2yjl7f7keexil1m4
ortli0o36zrzqau4cfc9eeg9s
x9ovgux75urb9wig4y9au93xb
exzaiwk4jid8mojgqb61sb0ze
sawl77ukhzoicyeeoca34nq8e
drk04gr7zs4j08ukzqs32hler
3830k88vhnouw0nrftnaggqw7
qe2gxi61ju8weluf7cgn7z2ck
uxl0xpvn20yg7cix736fyoh1h
smjeuink0pfpcfb9hak4osgax
jf1x06y3sl275ioj5z2yk0yxe

Total reclaimed space: 110.9MB
$ 
$ docker images
REPOSITORY   TAG       IMAGE ID       CREATED       SIZE
alpine       latest    706db57fb206   4 weeks ago   8.32MB
$ 
$ docker system df
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          1         1         8.322MB   0B (0%)
Containers      1         1         54B       0B (0%)
Local Volumes   1         0         48.12MB   48.12MB (100%)
Build Cache     0         0         0B        0B
$ 
$ 