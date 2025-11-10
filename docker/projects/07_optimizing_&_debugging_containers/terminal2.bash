$ docker run -d --name debugdemo flask-slim
0bf5ea9eb036e3ab365009e13e817f5dac428cfad34c19c9c6065abe9e2c6305
$ docker ps
CONTAINER ID   IMAGE        COMMAND           CREATED          STATUS          PORTS                                       NAMES
0bf5ea9eb036   flask-slim   "python app.py"   5 seconds ago    Up 5 seconds    5000/tcp                                    debugdemo
911343e9c36c   flask-slim   "python app.py"   57 seconds ago   Up 57 seconds   0.0.0.0:5001->5000/tcp, :::5001->5000/tcp   flask-slim
09d4095d0c6e   flask-fat    "python app.py"   2 minutes ago    Up 2 minutes    0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   flask-fat
$ docker inspect debugdemo
[
    {
        "Id": "0bf5ea9eb036e3ab365009e13e817f5dac428cfad34c19c9c6065abe9e2c6305",
        "Created": "2025-11-10T10:52:05.369306818Z",
        "Path": "python",
        "Args": [
            "app.py"
        ],
        "State": {
            "Status": "running",
            "Running": true,
            "Paused": false,
            "Restarting": false,
            "OOMKilled": false,
            "Dead": false,
            "Pid": 16961,
            "ExitCode": 0,
            "Error": "",
            "StartedAt": "2025-11-10T10:52:05.528760642Z",
            "FinishedAt": "0001-01-01T00:00:00Z"
        },
        "Image": "sha256:a28ae106dae38c92c9bcd343e27d619aed5a6001216e5bfa36671256d7b72fe6",
        "ResolvConfPath": "/var/lib/docker/containers/0bf5ea9eb036e3ab365009e13e817f5dac428cfad34c19c9c6065abe9e2c6305/resolv.conf",
        "HostnamePath": "/var/lib/docker/containers/0bf5ea9eb036e3ab365009e13e817f5dac428cfad34c19c9c6065abe9e2c6305/hostname",
        "HostsPath": "/var/lib/docker/containers/0bf5ea9eb036e3ab365009e13e817f5dac428cfad34c19c9c6065abe9e2c6305/hosts",
        "LogPath": "/var/lib/docker/containers/0bf5ea9eb036e3ab365009e13e817f5dac428cfad34c19c9c6065abe9e2c6305/0bf5ea9eb036e3ab365009e13e817f5dac428cfad34c19c9c6065abe9e2c6305-json.log",
        "Name": "/debugdemo",
        "RestartCount": 0,
        "Driver": "overlay2",
        "Platform": "linux",
        "MountLabel": "",
        "ProcessLabel": "",
        "AppArmorProfile": "",
        "ExecIDs": null,
        "HostConfig": {
            "Binds": null,
            "ContainerIDFile": "",
            "LogConfig": {
                "Type": "json-file",
                "Config": {}
            },
            "NetworkMode": "bridge",
            "PortBindings": {},
            "RestartPolicy": {
                "Name": "no",
                "MaximumRetryCount": 0
            },
            "AutoRemove": false,
            "VolumeDriver": "",
            "VolumesFrom": null,
            "ConsoleSize": [
                25,
                100
            ],
            "CapAdd": null,
            "CapDrop": null,
            "CgroupnsMode": "private",
            "Dns": [],
            "DnsOptions": [],
            "DnsSearch": [],
            "ExtraHosts": null,
            "GroupAdd": null,
            "IpcMode": "private",
            "Cgroup": "",
            "Links": null,
            "OomScoreAdj": 0,
            "PidMode": "",
            "Privileged": false,
            "PublishAllPorts": false,
            "ReadonlyRootfs": false,
            "SecurityOpt": null,
            "UTSMode": "",
            "UsernsMode": "",
            "ShmSize": 67108864,
            "Runtime": "runc",
            "Isolation": "",
            "CpuShares": 0,
            "Memory": 0,
            "NanoCpus": 0,
            "CgroupParent": "",
            "BlkioWeight": 0,
            "BlkioWeightDevice": [],
            "BlkioDeviceReadBps": [],
            "BlkioDeviceWriteBps": [],
            "BlkioDeviceReadIOps": [],
            "BlkioDeviceWriteIOps": [],
            "CpuPeriod": 0,
            "CpuQuota": 0,
            "CpuRealtimePeriod": 0,
            "CpuRealtimeRuntime": 0,
            "CpusetCpus": "",
            "CpusetMems": "",
            "Devices": [],
            "DeviceCgroupRules": null,
            "DeviceRequests": null,
            "MemoryReservation": 0,
            "MemorySwap": 0,
            "MemorySwappiness": null,
            "OomKillDisable": null,
            "PidsLimit": null,
            "Ulimits": [],
            "CpuCount": 0,
            "CpuPercent": 0,
            "IOMaximumIOps": 0,
            "IOMaximumBandwidth": 0,
            "MaskedPaths": [
                "/proc/asound",
                "/proc/acpi",
                "/proc/kcore",
                "/proc/keys",
                "/proc/latency_stats",
                "/proc/timer_list",
                "/proc/timer_stats",
                "/proc/sched_debug",
                "/proc/scsi",
                "/sys/firmware",
                "/sys/devices/virtual/powercap"
            ],
            "ReadonlyPaths": [
                "/proc/bus",
                "/proc/fs",
                "/proc/irq",
                "/proc/sys",
                "/proc/sysrq-trigger"
            ]
        },
        "GraphDriver": {
            "Data": {
                "LowerDir": "/var/lib/docker/overlay2/e0ff97483b0e2403a695552b16ee89c7dfaffad37c0734533bdd5da56d4e0a96-init/diff:/var/lib/docker/overlay2/lbv8hfb7sz4v0g41i2lf32vgy/diff:/var/lib/docker/overlay2/wk6d37wkonjivvzwsrrqs1q9m/diff:/var/lib/docker/overlay2/j3ntwwkzt3uz29vibk117i155/diff:/var/lib/docker/overlay2/5c048d0dc1f2062021c51d674e62750d5bade01c704ef4b45bd5df9ceda28d1e/diff:/var/lib/docker/overlay2/52a51cf9f7df28b82d5e016d1708754f9906cfb92af36e05d8c395c2a9f97216/diff:/var/lib/docker/overlay2/39287edf5e583529488cec4b2995c98991ca42e86fc79c6fd9663b5d19d62850/diff:/var/lib/docker/overlay2/24a1647a4dad5b5505d563664c9ad9a03d66cd422319b50e1aac6348c0279dd3/diff",
                "MergedDir": "/var/lib/docker/overlay2/e0ff97483b0e2403a695552b16ee89c7dfaffad37c0734533bdd5da56d4e0a96/merged",
                "UpperDir": "/var/lib/docker/overlay2/e0ff97483b0e2403a695552b16ee89c7dfaffad37c0734533bdd5da56d4e0a96/diff",
                "WorkDir": "/var/lib/docker/overlay2/e0ff97483b0e2403a695552b16ee89c7dfaffad37c0734533bdd5da56d4e0a96/work"
            },
            "Name": "overlay2"
        },
        "Mounts": [],
        "Config": {
            "Hostname": "0bf5ea9eb036",
            "Domainname": "",
            "User": "",
            "AttachStdin": false,
            "AttachStdout": false,
            "AttachStderr": false,
            "ExposedPorts": {
                "5000/tcp": {}
            },
            "Tty": false,
            "OpenStdin": false,
            "StdinOnce": false,
            "Env": [
                "PATH=/root/.local/bin:/usr/local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
                "LANG=C.UTF-8",
                "GPG_KEY=E3FF2839C048B25C084DEBE9B26995E310250568",
                "PYTHON_VERSION=3.9.25",
                "PYTHON_SHA256=00e07d7c0f2f0cc002432d1ee84d2a40dae404a99303e3f97701c10966c91834"
            ],
            "Cmd": [
                "python",
                "app.py"
            ],
            "Image": "flask-slim",
            "Volumes": null,
            "WorkingDir": "/app",
            "Entrypoint": null,
            "OnBuild": null,
            "Labels": {}
        },
        "NetworkSettings": {
            "Bridge": "",
            "SandboxID": "4a088d4839bdc31bc47ec00e14af8475ccdefa7b0d5d94cc1a2fed47b0fba800",
            "SandboxKey": "/var/run/docker/netns/4a088d4839bd",
            "Ports": {
                "5000/tcp": null
            },
            "HairpinMode": false,
            "LinkLocalIPv6Address": "",
            "LinkLocalIPv6PrefixLen": 0,
            "SecondaryIPAddresses": null,
            "SecondaryIPv6Addresses": null,
            "EndpointID": "ce810f62c74a258864f27e776be9f56525f01054f5cc23d0de67ff453d41295e",
            "Gateway": "172.18.0.1",
            "GlobalIPv6Address": "",
            "GlobalIPv6PrefixLen": 0,
            "IPAddress": "172.18.0.4",
            "IPPrefixLen": 24,
            "IPv6Gateway": "",
            "MacAddress": "02:42:ac:12:00:04",
            "Networks": {
                "bridge": {
                    "IPAMConfig": null,
                    "Links": null,
                    "Aliases": null,
                    "MacAddress": "02:42:ac:12:00:04",
                    "DriverOpts": null,
                    "NetworkID": "743c882d674e3c8e2a3a0523b431be5e086bf4ae9a712b3e4cd441ffd00163a1",
                    "EndpointID": "ce810f62c74a258864f27e776be9f56525f01054f5cc23d0de67ff453d41295e",
                    "Gateway": "172.18.0.1",
                    "IPAddress": "172.18.0.4",
                    "IPPrefixLen": 24,
                    "IPv6Gateway": "",
                    "GlobalIPv6Address": "",
                    "GlobalIPv6PrefixLen": 0,
                    "DNSNames": null
                }
            }
        }
    }
]
$ 
$ 
$ docker logs debugdemo
 * Serving Flask app 'app'
 * Debug mode: off
WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
 * Running on all addresses (0.0.0.0)
 * Running on http://127.0.0.1:5000
 * Running on http://172.18.0.4:5000
Press CTRL+C to quit
$ docker exec -it debugdemo sh
# ls 
app.py
# ps aux
sh: 2: ps: not found
# curl localhost:5000
sh: 3: curl: not found
# apt update && apt install -y procps curl
Hit:1 http://deb.debian.org/debian trixie InRelease
Get:2 http://deb.debian.org/debian trixie-updates InRelease [47.3 kB]
Get:3 http://deb.debian.org/debian-security trixie-security InRelease [43.4 kB]
Get:4 http://deb.debian.org/debian trixie/main amd64 Packages [9669 kB]
Get:5 http://deb.debian.org/debian trixie-updates/main amd64 Packages [5412 B]
Get:6 http://deb.debian.org/debian-security trixie-security/main amd64 Packages [69.3 kB]
Fetched 9834 kB in 1s (9086 kB/s)                           
All packages are up to date.    
Installing:                     
  curl  procps

Installing dependencies:
  bash-completion  libgssapi-krb5-2  libldap-common  libpsl5t64           libtasn1-6
  krb5-locales     libidn2-0         libldap2        librtmp1             libunistring5
  libbrotli1       libk5crypto3      libnghttp2-14   libsasl2-2           linux-sysctl-defaults
  libcom-err2      libkeyutils1      libnghttp3-9    libsasl2-modules     psmisc
  libcurl4t64      libkrb5-3         libp11-kit0     libsasl2-modules-db  publicsuffix
  libgnutls30t64   libkrb5support0   libproc2-0      libssh2-1t64

Suggested packages:
  gnutls-bin  libsasl2-modules-gssapi-mit        libsasl2-modules-otp
  krb5-doc    | libsasl2-modules-gssapi-heimdal  libsasl2-modules-sql
  krb5-user   libsasl2-modules-ldap

Summary:
  Upgrading: 0, Installing: 31, Removing: 0, Not Upgrading: 0
  Download size: 6919 kB
  Space needed: 21.9 MB / 730 GB available

Get:1 http://deb.debian.org/debian trixie/main amd64 linux-sysctl-defaults all 4.12 [5624 B]
Get:2 http://deb.debian.org/debian trixie/main amd64 libproc2-0 amd64 2:4.0.4-9 [65.6 kB]
Get:3 http://deb.debian.org/debian trixie/main amd64 procps amd64 2:4.0.4-9 [882 kB]
Get:4 http://deb.debian.org/debian trixie/main amd64 bash-completion all 1:2.16.0-7 [319 kB]
Get:5 http://deb.debian.org/debian trixie/main amd64 krb5-locales all 1.21.3-5 [101 kB]
Get:6 http://deb.debian.org/debian trixie/main amd64 libbrotli1 amd64 1.1.0-2+b7 [307 kB]
Get:7 http://deb.debian.org/debian trixie/main amd64 libkrb5support0 amd64 1.21.3-5 [33.0 kB]
Get:8 http://deb.debian.org/debian trixie/main amd64 libcom-err2 amd64 1.47.2-3+b3 [25.0 kB]
Get:9 http://deb.debian.org/debian trixie/main amd64 libk5crypto3 amd64 1.21.3-5 [81.5 kB]
Get:10 http://deb.debian.org/debian trixie/main amd64 libkeyutils1 amd64 1.6.3-6 [9456 B]
Get:11 http://deb.debian.org/debian trixie/main amd64 libkrb5-3 amd64 1.21.3-5 [326 kB]
Get:12 http://deb.debian.org/debian trixie/main amd64 libgssapi-krb5-2 amd64 1.21.3-5 [138 kB]
Progress: [ 99%] [█████████████████████████████████████████████████████████████████████████████▍] 
Get:14 http://deb.debian.org/debian trixie/main amd64 libidn2-0 amd64 2.3.8-2 [109 kB]
Get:15 http://deb.debian.org/debian trixie/main amd64 libsasl2-modules-db amd64 2.1.28+dfsg1-9 [19.8 kB]
Get:16 http://deb.debian.org/debian trixie/main amd64 libsasl2-2 amd64 2.1.28+dfsg1-9 [57.5 kB]
Get:17 http://deb.debian.org/debian trixie/main amd64 libldap2 amd64 2.6.10+dfsg-1 [194 kB]
Get:18 http://deb.debian.org/debian trixie/main amd64 libnghttp2-14 amd64 1.64.0-1.1 [76.0 kB]
Get:19 http://deb.debian.org/debian trixie/main amd64 libnghttp3-9 amd64 1.8.0-1 [67.7 kB]
Get:20 http://deb.debian.org/debian trixie/main amd64 libpsl5t64 amd64 0.21.2-1.1+b1 [57.2 kB]
Get:21 http://deb.debian.org/debian trixie/main amd64 libp11-kit0 amd64 0.25.5-3 [425 kB]
Get:22 http://deb.debian.org/debian trixie/main amd64 libtasn1-6 amd64 4.20.0-2 [49.9 kB]
Get:23 http://deb.debian.org/debian trixie/main amd64 libgnutls30t64 amd64 3.8.9-3 [1465 kB]
Get:24 http://deb.debian.org/debian trixie/main amd64 librtmp1 amd64 2.4+20151223.gitfa8646d.1-2+b5 [58.8 kB]
Get:25 http://deb.debian.org/debian trixie/main amd64 libssh2-1t64 amd64 1.11.1-1 [245 kB]
Get:26 http://deb.debian.org/debian trixie/main amd64 libcurl4t64 amd64 8.14.1-2 [391 kB]
Get:27 http://deb.debian.org/debian trixie/main amd64 curl amd64 8.14.1-2 [269 kB]
Get:28 http://deb.debian.org/debian trixie/main amd64 libldap-common all 2.6.10+dfsg-1 [35.1 kB]
Get:29 http://deb.debian.org/debian trixie/main amd64 libsasl2-modules amd64 2.1.28+dfsg1-9 [66.7 kB]
Get:30 http://deb.debian.org/debian trixie/main amd64 psmisc amd64 23.7-2 [267 kB]
Get:31 http://deb.debian.org/debian trixie/main amd64 publicsuffix all 20250328.1952-0.1 [296 kB]
Fetched 6919 kB in 0s (44.3 MB/s)       
debconf: unable to initialize frontend: Dialog
debconf: (No usable dialog-like program is installed, so the dialog based frontend cannot be used. at /usr/share/perl5/Debconf/FrontEnd/Dialog.pm line 79, <STDIN> line 31.)
debconf: falling back to frontend: Readline
debconf: unable to initialize frontend: Readline
debconf: (Can't locate Term/ReadLine.pm in @INC (you may need to install the Term::ReadLine module) (@INC entries checked: /etc/perl /usr/local/lib/x86_64-linux-gnu/perl/5.40.1 /usr/local/share/perl/5.40.1 /usr/lib/x86_64-linux-gnu/perl5/5.40 /usr/share/perl5 /usr/lib/x86_64-linux-gnu/perl-base /usr/lib/x86_64-linux-gnu/perl/5.40 /usr/share/perl/5.40 /usr/local/lib/site_perl) at /usr/share/perl5/Debconf/FrontEnd/Readline.pm line 8, <STDIN> line 31.)
debconf: falling back to frontend: Teletype
Extracting templates from packages: 100%
# 
$ 
$ docker exec -it debugdemo sh
# ls
app.py
# ps aux
USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root           1  0.4  0.0  38240 31588 ?        Ss   10:52   0:00 python app.py
root         101  0.0  0.0      0     0 ?        Z    10:53   0:00 [dpkg-preconfigu] <defunct>
root         479  0.3  0.0   2680  1536 pts/0    Ss   10:55   0:00 sh
root         486  0.0  0.0   6792  3072 pts/0    R+   10:55   0:00 ps aux
# 
# curl localhost:5000
{"message":"Hello from Slim Flask!"}
# 
# exit
$ docker stop debugdemo && docker rm debugdemo
debugdemo
debugdemo
$ docker system df
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          2         2         1.229GB   0B (0%)
Containers      2         2         2.406MB   0B (0%)
Local Volumes   1         0         48.12MB   48.12MB (100%)
Build Cache     22        0         11.44MB   11.44MB
$ docker system prune -f
Deleted build cache objects:
r8xb6kud9ql95g6dtqc1hu98l
j72zt8oc8undm8h0p7fiz4odb
umqr0js75glkyynz970xlu0y1
ar8byk9zi4f4bq5fh2n6uqhz6
2lqmlvljq1531npne0kar5s1j

Total reclaimed space: 11.44MB
$ docker system df
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          2         2         1.229GB   0B (0%)
Containers      2         2         2.406MB   0B (0%)
Local Volumes   1         0         48.12MB   48.12MB (100%)
Build Cache     17        0         0B        0B
$ 