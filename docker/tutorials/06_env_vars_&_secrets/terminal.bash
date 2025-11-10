$ docker run -d --name envtest -e MYNAME="Lakshit" -e ENV="dev" alpine sleep 1000
Unable to find image 'alpine:latest' locally
latest: Pulling from library/alpine
2d35ebdb57d9: Pull complete 
Digest: sha256:4b7ce07002c69e8f3d704a9c5d6fd3053be500b7f1c69fc0d80990c2ad8dd412
Status: Downloaded newer image for alpine:latest
725b63aad69c96d46c77c6f7eabb36d8ee69c95430a15ca641bd8f75030857e4
$ docker exec -it envtest env
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
HOSTNAME=725b63aad69c
TERM=xterm
MYNAME=Lakshit
ENV=dev
HOME=/root
$ 
$ 
$ 
$ echo "APP_ENV=testing" > .env
$ echo "VERSION=1.0" >> .env
$ 
$ cat .env 
APP_ENV=testing
VERSION=1.0
$ 
$ vi docker-compose.yml
$ cat docker-compose.yml 
version: "3.8"

services:
  envtest:
    image: alpine
    command: sleep 1000
    environment:
      - APP_ENV=${APP_ENV}
      - VERSION=${VERSION}

$ 
$ docker compose up -d
WARN[0000] /root/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
[+] Running 2/2
 ✔ Network root_default      Created                                                                                                                                                0.3s 
 ✔ Container root-envtest-1  Started                                                                                                                                                0.9s 
$ docker compose ps
WARN[0000] /root/docker-compose.yml: the attribute `version` is obsolete, it will be ignored, please remove it to avoid potential confusion 
NAME             IMAGE     COMMAND        SERVICE   CREATED         STATUS         PORTS
root-envtest-1   alpine    "sleep 1000"   envtest   6 seconds ago   Up 6 seconds   
$ docker exec -it root-envtest-1 env
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
HOSTNAME=22a7ad8811f1
TERM=xterm
APP_ENV=testing
VERSION=1.0
HOME=/root
$ 
