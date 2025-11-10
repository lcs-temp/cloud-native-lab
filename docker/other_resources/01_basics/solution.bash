$ ls
docker-labs  workspace
$ 
$ 
$ mkdir solution_basics
$ cd solution_basics/
$ vi app.py
$ echo "Flask==2.3.2" > requirements.txt
$ ls
app.py  requirements.txt
$ 
$ cat > Dockerfile << 'EOF'
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python", "app.py"]
EOF
$ 
$ cat Dockerfile
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python", "app.py"]
$ ls
Dockerfile  app.py  requirements.txt
$ 
$ docker build -t flask-hello:v1 .
[+] Building 40.4s (10/10) FINISHED                                                                                                                                       docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                0.0s
 => => transferring dockerfile: 195B                                                                                                                                                0.0s
 => [internal] load metadata for docker.io/library/python:3.11-slim                                                                                                                30.9s
 => [internal] load .dockerignore                                                                                                                                                   0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [1/5] FROM docker.io/library/python:3.11-slim@sha256:8eb5fc663972b871c528fef04be4eaa9ab8ab4539a5316c4b8c133771214a617                                                           4.5s
 => => resolve docker.io/library/python:3.11-slim@sha256:8eb5fc663972b871c528fef04be4eaa9ab8ab4539a5316c4b8c133771214a617                                                           0.0s
 => => sha256:ff15e80be861655d8eaf4fe97b2b83d7003c34119848f2febd31bd84406c92bb 5.38kB / 5.38kB                                                                                      0.0s
 => => sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d 29.78MB / 29.78MB                                                                                    0.4s
 => => sha256:a9ffe18d7fdb9bb2f5b878fdc08887ef2d9644c86f5d4e07cc2e80b783fbea04 1.29MB / 1.29MB                                                                                      0.1s
 => => sha256:e73850a50582f63498f7551a987cc493e848413fcae176379acff9144341f77f 14.36MB / 14.36MB                                                                                    0.4s
 => => sha256:8eb5fc663972b871c528fef04be4eaa9ab8ab4539a5316c4b8c133771214a617 10.37kB / 10.37kB                                                                                    0.0s
 => => sha256:a0e69305a97c7eaa814e4a983585e779106daa209ed1f3495902f2e0d938a6f1 1.75kB / 1.75kB                                                                                      0.0s
 => => sha256:19fb8589da0207a0e7d3baa0c1b71a67136b1ad06c4b2e65cc771664592e6d9e 249B / 249B                                                                                          0.2s
 => => extracting sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d                                                                                           2.0s
 => => extracting sha256:a9ffe18d7fdb9bb2f5b878fdc08887ef2d9644c86f5d4e07cc2e80b783fbea04                                                                                           0.2s
 => => extracting sha256:e73850a50582f63498f7551a987cc493e848413fcae176379acff9144341f77f                                                                                           1.5s
 => => extracting sha256:19fb8589da0207a0e7d3baa0c1b71a67136b1ad06c4b2e65cc771664592e6d9e                                                                                           0.0s
 => [internal] load build context                                                                                                                                                   0.0s
 => => transferring context: 454B                                                                                                                                                   0.0s
 => [2/5] WORKDIR /app                                                                                                                                                              0.2s
 => [3/5] COPY requirements.txt .                                                                                                                                                   0.0s
 => [4/5] RUN pip install --no-cache-dir -r requirements.txt                                                                                                                        4.2s
 => [5/5] COPY . .                                                                                                                                                                  0.1s 
 => exporting to image                                                                                                                                                              0.3s 
 => => exporting layers                                                                                                                                                             0.3s 
 => => writing image sha256:b386497db303b3f3b10ab789a81181c6d82f12a0206a74c4a8e48460bc5a588d                                                                                        0.0s 
 => => naming to docker.io/library/flask-hello:v1                                                                                                                                   0.0s 
$                                                                                                                                                                                        
$ docker images
REPOSITORY    TAG       IMAGE ID       CREATED          SIZE
flask-hello   v1        b386497db303   16 seconds ago   140MB
$ 
$ docker run -d -p 5000:5000 flask-hello:v1
a500e0ee9e6a8b26f1dad116f9d1d59e4a0a455f71a5d7cd939330599601cded
$ docker ps
CONTAINER ID   IMAGE            COMMAND           CREATED         STATUS         PORTS                                       NAMES
a500e0ee9e6a   flask-hello:v1   "python app.py"   6 seconds ago   Up 5 seconds   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   determined_visvesvaraya
$ 
$ curl http://localhost:5000
Hello from Flask!$ 
$ 
$ docker stop $(docker ps -q)
a500e0ee9e6a
$ docker rm $(docker ps -aq)
a500e0ee9e6a
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker images
REPOSITORY    TAG       IMAGE ID       CREATED         SIZE
flask-hello   v1        b386497db303   2 minutes ago   140MB
$ 