$ docker run -it --name data-problem busybox
Unable to find image 'busybox:latest' locally
latest: Pulling from library/busybox
e59838ecfec5: Pull complete 
Digest: sha256:e3652a00a2fabd16ce889f0aa32c38eec347b997e73bd09e69c962ec7f8732ee
Status: Downloaded newer image for busybox:latest
/ # 
/ # docker images
sh: docker: not found
/ # 
/ # 
/ # echo "Hello from container" > /data.txt
/ # ls
bin       data.txt  dev       etc       home      lib       lib64     proc      root      sys       tmp       usr       var
/ # cat /data.txt
Hello from container
/ # exit
$ docker images
REPOSITORY   TAG       IMAGE ID       CREATED         SIZE
busybox      latest    08ef35a1c3f0   13 months ago   4.43MB
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED              STATUS                      PORTS     NAMES
eb7fa3b49e5a   busybox   "sh"      About a minute ago   Exited (0) 15 seconds ago             data-problem
$ 
$ docker rm data-problem
data-problem
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ 
$ 
$ docker run -it busybox ls /
bin    dev    etc    home   lib    lib64  proc   root   sys    tmp    usr    var
$ 
$ docker volume create mydata
mydata
$ 
$ docker volumes
docker: 'volumes' is not a docker command.
See 'docker --help'
$ docker volume 

Usage:  docker volume COMMAND

Manage volumes

Commands:
  create      Create a volume
  inspect     Display detailed information on one or more volumes
  ls          List volumes
  prune       Remove unused local volumes
  rm          Remove one or more volumes

Run 'docker volume COMMAND --help' for more information on a command.
$ docker volume ls
DRIVER    VOLUME NAME
local     mydata
$ docker volume inspect mydata
[
    {
        "CreatedAt": "2025-11-03T13:51:45Z",
        "Driver": "local",
        "Labels": null,
        "Mountpoint": "/var/lib/docker/volumes/mydata/_data",
        "Name": "mydata",
        "Options": null,
        "Scope": "local"
    }
]
$ 
$ docker run -it -v mydata:/data --name volume-test busybox
/ # 
/ # ls
bin    data   dev    etc    home   lib    lib64  proc   root   sys    tmp    usr    var
/ # echo "This is persistent" > /data/message.txt
/ # ls /data
message.txt
/ # cat /data/message.txt
This is persistent
/ # 
/ # exit
$ 
$ ls
workspace
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED              STATUS                      PORTS     NAMES
04f0d645cd91   busybox   "sh"      About a minute ago   Exited (0) 33 seconds ago             volume-test
885525c61b81   busybox   "ls /"    2 minutes ago        Exited (0) 2 minutes ago              agitated_snyder
$ docker rm 04f0d645cd91
04f0d645cd91
$ 
$ docker run -it -v mydata:/data busybox ls /data
message.txt
$ docker run -it -v mydata:/data busybox cat /data/message.txt
This is persistent
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND                  CREATED          STATUS                      PORTS     NAMES
6837909d0808   busybox   "cat /data/message.t…"   11 seconds ago   Exited (0) 10 seconds ago             objective_bassi
2a0843b55f83   busybox   "ls /data"               30 seconds ago   Exited (0) 29 seconds ago             upbeat_torvalds
885525c61b81   busybox   "ls /"                   3 minutes ago    Exited (0) 3 minutes ago              agitated_snyder
$ 
$ ls
workspace
$ mkdir bind_data
$ ls
bind_data  workspace
$ 
$ docker run -it -v $(pwd)/bind_data:/data busybox
/ # ls
bin    data   dev    etc    home   lib    lib64  proc   root   sys    tmp    usr    var
/ # ls data/
/ # echo "Bind mount works" > /data/test.txt
/ # exit
$ 
$ cat bind_data/test.txt
Bind mount works
$ 
$ docker volume inspect mydata
[
    {
        "CreatedAt": "2025-11-03T13:51:45Z",
        "Driver": "local",
        "Labels": null,
        "Mountpoint": "/var/lib/docker/volumes/mydata/_data",
        "Name": "mydata",
        "Options": null,
        "Scope": "local"
    }
]
$ docker volume ls
DRIVER    VOLUME NAME
local     mydata
$ 
$ docker volume rm mydata
Error response from daemon: remove mydata: volume is in use - [6837909d080879cc944a26250c42e668d243f5ed1e0824c3e46e829fd96c00b1, 2a0843b55f830b46e83ed9e36008bff06fc94dbde0bd40a33c03bd1101d3791b]
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND                  CREATED              STATUS                      PORTS     NAMES
71250fbaadcf   busybox   "sh"                     About a minute ago   Exited (0) 54 seconds ago             cool_hertz
6837909d0808   busybox   "cat /data/message.t…"   2 minutes ago        Exited (0) 2 minutes ago              objective_bassi
2a0843b55f83   busybox   "ls /data"               2 minutes ago        Exited (0) 2 minutes ago              upbeat_torvalds
885525c61b81   busybox   "ls /"                   6 minutes ago        Exited (0) 6 minutes ago              agitated_snyder
$ docker rm $(docker ps -a)
71250fbaadcf
2
6
agitated_snyder
Error response from daemon: No such container: CONTAINER
Error response from daemon: No such container: ID
Error response from daemon: No such container: IMAGE
Error response from daemon: No such container: COMMAND
Error response from daemon: No such container: CREATED
Error response from daemon: No such container: STATUS
Error response from daemon: No such container: PORTS
Error response from daemon: No such container: NAMES
Error response from daemon: No such container: busybox
Error response from daemon: No such container: "sh"
Error response from daemon: No such container: About
Error response from daemon: No such container: a
Error response from daemon: No such container: minute
Error response from daemon: No such container: ago
Error response from daemon: No such container: Exited
Error response from daemon: No such container: (0)
Error response from daemon: No such container: About
Error response from daemon: No such container: a
Error response from daemon: No such container: minute
Error response from daemon: No such container: ago
Error response from daemon: removal of container cool_hertz is already in progress
Error response from daemon: removal of container 6837909d0808 is already in progress
Error response from daemon: No such container: busybox
Error response from daemon: No such container: "cat
Error response from daemon: No such container: data/message.t…"
Error response from daemon: removal of container 2 is already in progress
Error response from daemon: No such container: minutes
Error response from daemon: No such container: ago
Error response from daemon: No such container: Exited
Error response from daemon: No such container: (0)
Error response from daemon: No such container: minutes
Error response from daemon: No such container: ago
Error response from daemon: removal of container objective_bassi is already in progress
Error response from daemon: removal of container 2a0843b55f83 is already in progress
Error response from daemon: No such container: busybox
Error response from daemon: No such container: "ls
Error response from daemon: No such container: data"
Error response from daemon: No such container: 3
Error response from daemon: No such container: minutes
Error response from daemon: No such container: ago
Error response from daemon: No such container: Exited
Error response from daemon: No such container: (0)
Error response from daemon: No such container: 3
Error response from daemon: No such container: minutes
Error response from daemon: No such container: ago
Error response from daemon: removal of container upbeat_torvalds is already in progress
Error response from daemon: removal of container 885525c61b81 is already in progress
Error response from daemon: No such container: busybox
Error response from daemon: No such container: "ls
Error response from daemon: No such container: "
Error response from daemon: removal of container 6 is already in progress
Error response from daemon: No such container: minutes
Error response from daemon: No such container: ago
Error response from daemon: No such container: Exited
Error response from daemon: No such container: (0)
Error response from daemon: No such container: minutes
Error response from daemon: No such container: ago
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ 
$ docker cp volume-test:/data/message.txt ./backup.txt
Error response from daemon: No such container: volume-test
$ 
$ docker volume create mydata
mydata
$ 
$ docker run -it -v mydata:/data --name volume-test busybox
/ # echo "This is persistent" > /data/message.txt
/ # ls /data
message.txt
/ # cat /data/message.txt
This is persistent
/ # 
/ # exit
$ 
$ docker cp volume-test:/data/message.txt ./backup.txt
Successfully copied 2.05kB to /root/backup.txt
$ ls
backup.txt  bind_data  workspace
$ cat backup.txt 
This is persistent
$ 
$ docker cp ./backup.txt volume-test:/data/
Successfully copied 2.05kB to volume-test:/data/
$ 
$ docker ps -a 
CONTAINER ID   IMAGE     COMMAND   CREATED         STATUS                     PORTS     NAMES
62b47371a8d9   busybox   "sh"      2 minutes ago   Exited (0) 2 minutes ago             volume-test
$ docker ps -aq
62b47371a8d9
$ docker rm $(docker ps -aq)
62b47371a8d9
$ 