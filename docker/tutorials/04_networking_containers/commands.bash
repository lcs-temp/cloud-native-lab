### ----------------
### TERMINAL 1
### ----------------

$ docker run -d --name web1 nginx
Unable to find image 'nginx:latest' locally
latest: Pulling from library/nginx
d7ecded7702a: Pull complete 
266626526d42: Pull complete 
320b0949be89: Pull complete 
d921c57c6a81: Pull complete 
9def903993e4: Pull complete 
52bc359bcbd7: Pull complete 
e2f8e296d9df: Pull complete 
Digest: sha256:1beed3ca46acebe9d3fb62e9067f03d05d5bfa97a00f30938a0a3580563272ad
Status: Downloaded newer image for nginx:latest
813591c021f0ca477ce483b0dc8be5a24784c9fa85e36651f931f3f8202facce
$ 
$ docker run -it --name client1 busybox sh
Unable to find image 'busybox:latest' locally
latest: Pulling from library/busybox
e59838ecfec5: Pull complete 
Digest: sha256:e3652a00a2fabd16ce889f0aa32c38eec347b997e73bd09e69c962ec7f8732ee
Status: Downloaded newer image for busybox:latest
/ # wget web1
wget: bad address 'web1'
/ # $ ^C
$ 

### ----------------
### TERMINAL 2
### ----------------

$ docker network ls
NETWORK ID     NAME      DRIVER    SCOPE
69d2a2babf1b   bridge    bridge    local
7b8df1dfb225   host      host      local
7f86d8056f13   none      null      local
$ docker inspect bridge
[
    {
        "Name": "bridge",
        "Id": "69d2a2babf1baa7fe87bd013565951c269fd8007789e8e8d32de12f10442b153",
        "Created": "2025-11-05T12:25:16.224427135Z",
        "Scope": "local",
        "Driver": "bridge",
        "EnableIPv6": false,
        "IPAM": {
            "Driver": "default",
            "Options": null,
            "Config": [
                {
                    "Subnet": "172.18.0.0/24",
                    "Gateway": "172.18.0.1"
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
            "6c190f576a59e865f8199606f2e9eeb1653bf04917a594421838897b0dccd20f": {
                "Name": "client1",
                "EndpointID": "6d326a634ac071e5a673d582226712269cde9240d6c40bc529b96c11581cc3e5",
                "MacAddress": "02:42:ac:12:00:03",
                "IPv4Address": "172.18.0.3/24",
                "IPv6Address": ""
            },
            "813591c021f0ca477ce483b0dc8be5a24784c9fa85e36651f931f3f8202facce": {
                "Name": "web1",
                "EndpointID": "70b0d6c636c5c4367b3fbf65c9a439cbfbe93a6021e43eb80dfd1e97ac8f40c9",
                "MacAddress": "02:42:ac:12:00:02",
                "IPv4Address": "172.18.0.2/24",
                "IPv6Address": ""
            }
        },
        "Options": {
            "com.docker.network.bridge.default_bridge": "true",
            "com.docker.network.bridge.enable_icc": "true",
            "com.docker.network.bridge.enable_ip_masquerade": "true",
            "com.docker.network.bridge.host_binding_ipv4": "0.0.0.0",
            "com.docker.network.bridge.name": "docker0",
            "com.docker.network.driver.mtu": "1500"
        },
        "Labels": {}
    }
$ docker exec client1 ping -c2 $(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' web1)
PING 172.18.0.2 (172.18.0.2): 56 data bytespect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}
64 bytes from 172.18.0.2: seq=0 ttl=64 time=0.164 ms
64 bytes from 172.18.0.2: seq=1 ttl=64 time=0.189 ms

--- 172.18.0.2 ping statistics ---
2 packets transmitted, 2 packets received, 0% packet loss
round-trip min/avg/max = 0.164/0.176/0.189 ms
$ 
$ docker network create mynet
562525fb1354b6d8cff9d0c640dd1ada6c951174560249de0f95d1acd6f54ba3
$ docker network ls
NETWORK ID     NAME      DRIVER    SCOPE
69d2a2babf1b   bridge    bridge    local
7b8df1dfb225   host      host      local
562525fb1354   mynet     bridge    local
7f86d8056f13   none      null      local
$ docker run -d --name web2 --network mynet nginx
95b74b5f14865c0b7f9d47151c4d93138d2897fa526bc50a732222ad896df72c
$ docker run -it --name client2 --network mynet busybox sh
/ # wget web2
Connecting to web2 (172.17.0.2:80)
saving to 'index.html'
index.html           100% |****************************************************|   615  0:00:00 ETA
'index.html' saved
/ # $ ^C
$ 

### ----------------
### TERMINAL 3
### ----------------

$ docker network inspect mynet
[
    {
        "Name": "mynet",
        "Id": "562525fb1354b6d8cff9d0c640dd1ada6c951174560249de0f95d1acd6f54ba3",
        "Created": "2025-11-05T12:47:10.150904518Z",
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
            "95b74b5f14865c0b7f9d47151c4d93138d2897fa526bc50a732222ad896df72c": {
                "Name": "web2",
                "EndpointID": "2c02b6bc3b1051ab03749c3d969a9ecf1c7bc2ddd5f2b3c7265a63a7d162fb2e",
                "MacAddress": "02:42:ac:11:00:02",
                "IPv4Address": "172.17.0.2/16",
                "IPv6Address": ""
            },
            "97163a56a7e875208477919bff20c0e88a914239a1bfdc69f8e725149f57acd0": {
                "Name": "client2",
                "EndpointID": "fefd3ff09197b0aef1852adec2bd98daa64a89dc1070d9ad9cf0f4953540c648",
                "MacAddress": "02:42:ac:11:00:03",
                "IPv4Address": "172.17.0.3/16",
                "IPv6Address": ""
            }
        },
        "Options": {},
        "Labels": {}
    }
]
$ docker rm -f web1 client1 web2 client2
web1
client1
web2
client2
$ docker network rm mynet
mynet
$ 

### ----------------
### TERMINAL 4
### ----------------

$ docker run -d --name web1 nginx
1f423e690dc5e5a1131f05a116b98017cfbf55423d07e3acf0a9c5ec4f2153af
$ docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' web1
172.18.0.2
$ docker run -it --rm --name client1 busybox sh
/ # ping web1
ping: bad address 'web1'
/ # ping 172.18.0.2
PING 172.18.0.2 (172.18.0.2): 56 data bytes
64 bytes from 172.18.0.2: seq=0 ttl=64 time=0.393 ms
64 bytes from 172.18.0.2: seq=1 ttl=64 time=0.218 ms
64 bytes from 172.18.0.2: seq=2 ttl=64 time=0.228 ms
64 bytes from 172.18.0.2: seq=3 ttl=64 time=0.190 ms
^C
--- 172.18.0.2 ping statistics ---
4 packets transmitted, 4 packets received, 0% packet loss
round-trip min/avg/max = 0.190/0.257/0.393 ms
/ # exit
$ 
$ docker network create mynet
3f0496355eb5ddf70ae0a05e89a5baf75df1598f6e31b35a5f6c133bf40516cc
$ 
$ docker run -d --name web2 --network mynet nginx
9ed28a730f7e16546153417cd1d84d82e03987519a0a9bf1b0df2e0a7fd52abc
$ docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' web2
172.17.0.2
$ docker run -it --rm --name client2 --network mynet busybox sh
/ # ping web2
PING web2 (172.17.0.2): 56 data bytes
64 bytes from 172.17.0.2: seq=0 ttl=64 time=0.461 ms
64 bytes from 172.17.0.2: seq=1 ttl=64 time=0.325 ms
64 bytes from 172.17.0.2: seq=2 ttl=64 time=0.216 ms
64 bytes from 172.17.0.2: seq=3 ttl=64 time=0.155 ms
64 bytes from 172.17.0.2: seq=4 ttl=64 time=0.230 ms
^C
--- web2 ping statistics ---
5 packets transmitted, 5 packets received, 0% packet loss
round-trip min/avg/max = 0.155/0.277/0.461 ms
/ # 
/ # ping 172.17.0.2
PING 172.17.0.2 (172.17.0.2): 56 data bytes
64 bytes from 172.17.0.2: seq=0 ttl=64 time=0.220 ms
64 bytes from 172.17.0.2: seq=1 ttl=64 time=0.201 ms
64 bytes from 172.17.0.2: seq=2 ttl=64 time=0.230 ms
64 bytes from 172.17.0.2: seq=3 ttl=64 time=0.179 ms
^C
--- 172.17.0.2 ping statistics ---
4 packets transmitted, 4 packets received, 0% packet loss
round-trip min/avg/max = 0.179/0.207/0.230 ms
/ # 
/ # exit
$ docker rm -f web1 web2
web1
web2
$ docker network rm mynet mynet2
mynet
mynet2
$ 