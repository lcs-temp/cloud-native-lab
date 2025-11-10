$ ls
Dockerfile.slim  Dockerfile.unoptimized  requirements.txt  workspace
$ rm -rf *
$ ls
$ 
$ 
$ mkdir slim-flask/
$ cd slim-flask/
$ vi app.py
$ vi requirements.txt
$ vi Dockerfile
$ 
$ cat app.py 
from flask import Flask
app = Flask(__name__)

@app.route("/")
def home():
    return {"message": "Hello from Slim Flask!"}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

$ cat requirements.txt 
flask==2.3.3

$ cat Dockerfile 
FROM python:3.9
WORKDIR /app
COPY . .
RUN pip install -r requirements.txt
CMD ["python", "app.py"]

$ 
$ docker build -t flask-fat -f Dockerfile .
[+] Building 65.3s (9/9) FINISHED                                                                               docker:default
 => [internal] load build definition from Dockerfile                                                                      0.0s
 => => transferring dockerfile: 137B                                                                                      0.0s
 => [internal] load metadata for docker.io/library/python:3.9                                                            30.8s
 => [internal] load .dockerignore                                                                                         0.0s
 => => transferring context: 2B                                                                                           0.0s
 => [internal] load build context                                                                                         0.0s
 => => transferring context: 425B                                                                                         0.0s
 => [1/4] FROM docker.io/library/python:3.9@sha256:da5aee29682d12a6649f51c8d6f15b87deb3e6c524b923c41d0cb3304d07c913      28.1s
 => => resolve docker.io/library/python:3.9@sha256:da5aee29682d12a6649f51c8d6f15b87deb3e6c524b923c41d0cb3304d07c913       0.0s
 => => sha256:da5aee29682d12a6649f51c8d6f15b87deb3e6c524b923c41d0cb3304d07c913 10.30kB / 10.30kB                          0.0s
 => => sha256:bcd3da5974912584a81ed86fd944ab5fba9093ff1c9a0b0ed18349f9a69e4762 6.23kB / 6.23kB                            0.0s
 => => sha256:89d573bf42b377ce6a5a0451c15388849686fa4058efd68999f3b014daeb5b55 25.62MB / 25.62MB                          0.5s
 => => sha256:26dfe2fac1c486e9aaf41d1028ed30be2c442aa84af44462bc7bac8c148ffb13 67.78MB / 67.78MB                          2.0s
 => => sha256:d6ca7d9522a172c424721d3509ee12079f7864a742b6adf1eeb66b6c405307ee 2.32kB / 2.32kB                            0.0s
 => => sha256:795dbedde24d2c72dafd2b71fe36643552e56859c0e29cdb095ed54b825fbaa2 49.28MB / 49.28MB                          1.4s
 => => sha256:79d5bd8a8d262418bf22e705535ce38c6789dc72e319d76b30aafa5c331b6924 235.93MB / 235.93MB                        4.0s
 => => sha256:081ccf923272c30c6072c6ff1617d9072e03ab2a90a431951d325d45e296962b 6.10MB / 6.10MB                            1.7s
 => => extracting sha256:795dbedde24d2c72dafd2b71fe36643552e56859c0e29cdb095ed54b825fbaa2                                 3.9s
 => => sha256:c9723aa529b03c40e66d0aee927a410b4719528ab865af6e0bac1b7c9b10829e 20.37MB / 20.37MB                          2.3s
 => => sha256:91c91c91f1d23f4edf4280a8fe935f14340fec43a7a3576149a7cffcf70c2f9b 250B / 250B                                2.1s
 => => extracting sha256:89d573bf42b377ce6a5a0451c15388849686fa4058efd68999f3b014daeb5b55                                 1.2s
 => => extracting sha256:26dfe2fac1c486e9aaf41d1028ed30be2c442aa84af44462bc7bac8c148ffb13                                 4.9s
 => => extracting sha256:79d5bd8a8d262418bf22e705535ce38c6789dc72e319d76b30aafa5c331b6924                                13.2s
 => => extracting sha256:081ccf923272c30c6072c6ff1617d9072e03ab2a90a431951d325d45e296962b                                 0.5s
 => => extracting sha256:c9723aa529b03c40e66d0aee927a410b4719528ab865af6e0bac1b7c9b10829e                                 1.6s
 => => extracting sha256:91c91c91f1d23f4edf4280a8fe935f14340fec43a7a3576149a7cffcf70c2f9b                                 0.0s
 => [2/4] WORKDIR /app                                                                                                    0.1s
 => [3/4] COPY . .                                                                                                        0.1s
 => [4/4] RUN pip install -r requirements.txt                                                                             5.8s
 => exporting to image                                                                                                    0.3s
 => => exporting layers                                                                                                   0.3s
 => => writing image sha256:ab2307c3495a7b612b4ac167dbb87d23ca206f7a45a35224051eb260c066d2a0                              0.0s
 => => naming to docker.io/library/flask-fat                                                                              0.0s
$ 
$ docker run -d -p 5000:5000 --name flask-fat flask-fat
09d4095d0c6e990cfcafc0155a0c5eca627b59ccfd29eb8cb7fda3f4ce15c8ee
$ 
$ docker images | grep flask
flask-fat    latest    ab2307c3495a   16 seconds ago   1.1GB
$ 
$ vi Dockerfile.slim 
$ 
$ cat Dockerfile.slim 
# Stage 1 – Builder
FROM python:3.9 AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user -r requirements.txt

# Stage 2 – Runtime
FROM python:3.9-slim
WORKDIR /app
COPY --from=builder /root/.local /root/.local
ENV PATH=/root/.local/bin:$PATH
COPY app.py .
EXPOSE 5000
CMD ["python", "app.py"]

$ docker build -t flask-slim -f Dockerfile.slim .
[+] Building 37.4s (14/14) FINISHED                                                                                                                                       docker:default
 => [internal] load build definition from Dockerfile.slim                                                                                                                           0.0s
 => => transferring dockerfile: 360B                                                                                                                                                0.0s
 => [internal] load metadata for docker.io/library/python:3.9-slim                                                                                                                 30.8s
 => [internal] load metadata for docker.io/library/python:3.9                                                                                                                      30.8s
 => [internal] load .dockerignore                                                                                                                                                   0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [builder 1/4] FROM docker.io/library/python:3.9@sha256:da5aee29682d12a6649f51c8d6f15b87deb3e6c524b923c41d0cb3304d07c913                                                         0.0s
 => [stage-1 1/4] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                    4.9s
 => => resolve docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                            0.0s
 => => sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b 10.36kB / 10.36kB                                                                                    0.0s
 => => sha256:dad5b29e3506c35e0fd222736f4d4ef25d21b219acdd73f7bb41d59996ca8e0d 1.74kB / 1.74kB                                                                                      0.0s
 => => sha256:085da638e1b8a449514c3fda83ff50a3bffae4418b050cfacd87e5722071f497 5.40kB / 5.40kB                                                                                      0.0s
 => => sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d 29.78MB / 29.78MB                                                                                    0.5s
 => => sha256:b3ec39b36ae8c03a3e09854de4ec4aa08381dfed84a9daa075048c2e3df3881d 1.29MB / 1.29MB                                                                                      0.0s
 => => sha256:fc74430849022d13b0d44b8969a953f842f59c6e9d1a0c2c83d710affa286c08 13.88MB / 13.88MB                                                                                    0.3s
 => => sha256:ea56f685404adf81680322f152d2cfec62115b30dda481c2c450078315beb508 251B / 251B                                                                                          0.0s
 => => extracting sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d                                                                                           2.2s
 => => extracting sha256:b3ec39b36ae8c03a3e09854de4ec4aa08381dfed84a9daa075048c2e3df3881d                                                                                           0.2s
 => => extracting sha256:fc74430849022d13b0d44b8969a953f842f59c6e9d1a0c2c83d710affa286c08                                                                                           1.5s
 => => extracting sha256:ea56f685404adf81680322f152d2cfec62115b30dda481c2c450078315beb508                                                                                           0.0s
 => [internal] load build context                                                                                                                                                   0.0s
 => => transferring context: 63B                                                                                                                                                    0.0s
 => CACHED [builder 2/4] WORKDIR /app                                                                                                                                               0.0s
 => [builder 3/4] COPY requirements.txt .                                                                                                                                           0.0s
 => [builder 4/4] RUN pip install --user -r requirements.txt                                                                                                                        5.9s
 => [stage-1 2/4] WORKDIR /app                                                                                                                                                      0.2s
 => [stage-1 3/4] COPY --from=builder /root/.local /root/.local                                                                                                                     0.2s 
 => [stage-1 4/4] COPY app.py .                                                                                                                                                     0.0s 
 => exporting to image                                                                                                                                                              0.2s 
 => => exporting layers                                                                                                                                                             0.1s 
 => => writing image sha256:a28ae106dae38c92c9bcd343e27d619aed5a6001216e5bfa36671256d7b72fe6                                                                                        0.0s 
 => => naming to docker.io/library/flask-slim                                                                                                                                       0.0s 
$ docker run -d -p 5001:5000 --name flask-slim flask-slim
911343e9c36c3e97c7d6d11d3197b4f14d34eb6a7cb90de499c9553712be17fa
$ 
$ docker images | grep flask
flask-slim   latest    a28ae106dae3   16 seconds ago   126MB
flask-fat    latest    ab2307c3495a   2 minutes ago    1.1GB
$ 
$ docker ps
CONTAINER ID   IMAGE        COMMAND           CREATED          STATUS          PORTS                                       NAMES
911343e9c36c   flask-slim   "python app.py"   15 seconds ago   Up 15 seconds   0.0.0.0:5001->5000/tcp, :::5001->5000/tcp   flask-slim
09d4095d0c6e   flask-fat    "python app.py"   2 minutes ago    Up 2 minutes    0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   flask-fat
$ 