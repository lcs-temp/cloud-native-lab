$ mkdir -p ~/docker-labs/foundation/flask-app
$ cd ~/docker-labs/foundation/flask-app
$ ls
$ pwd
/root/docker-labs/foundation/flask-app
$ vi app.py
$ vi requirements.txt
$ 
$ cat app.py 
from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello():
    return "Hello from Flask inside Docker!"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
$ cat requirements.txt 
flask==2.2.5
$ 
$ 
$ vi Dockerfile
$ cat Dockerfile 
# Use an official Python base image
FROM python:3.12-slim

# Set working directory inside container
WORKDIR /app

# Copy dependency list and install
COPY requirements.txt .
RUN pip install -r requirements.txt

# Copy the application code
COPY . .

# Expose Flask’s default port
EXPOSE 5000

# Command to run the app
CMD ["python", "app.py"]

$ 
$ ls
Dockerfile  app.py  requirements.txt
$ 
$ docker images
REPOSITORY   TAG       IMAGE ID   CREATED   SIZE
$ 
$ docker build -t flask-app .
[+] Building 67.3s (10/10) FINISHED                                                                                                                                       docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                0.0s
 => => transferring dockerfile: 383B                                                                                                                                                0.0s
 => [internal] load metadata for docker.io/library/python:3.12-slim                                                                                                                31.9s
 => [internal] load .dockerignore                                                                                                                                                   0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [1/5] FROM docker.io/library/python:3.12-slim@sha256:e97cf9a2e84d604941d9902f00616db7466ff302af4b1c3c67fb7c522efa8ed9                                                          33.0s
 => => resolve docker.io/library/python:3.12-slim@sha256:e97cf9a2e84d604941d9902f00616db7466ff302af4b1c3c67fb7c522efa8ed9                                                          30.1s
 => => sha256:324231aabbd84383faa67463fb653f94cfab52b71ec3a56f4c49b294aee25968 5.58kB / 5.58kB                                                                                      0.0s
 => => sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d 29.78MB / 29.78MB                                                                                    0.3s
 => => sha256:f2a111092025316a53c811d958b8c96faf9e98f6245c9a9cc1b7d3ff8936ac76 1.29MB / 1.29MB                                                                                      0.8s
 => => sha256:79f2dc6dd7d858f8963f236b2ab93a0f607fc2e3554e19e244b3c9db593c880b 12.11MB / 12.11MB                                                                                    2.2s
 => => sha256:e97cf9a2e84d604941d9902f00616db7466ff302af4b1c3c67fb7c522efa8ed9 10.37kB / 10.37kB                                                                                    0.0s
 => => sha256:408ad54fa40b7a4fff7cb21ce6e1b74eb5154bfc6c0fbd0af98560c1850db88f 1.75kB / 1.75kB                                                                                      0.0s
 => => extracting sha256:38513bd7256313495cdd83b3b0915a633cfa475dc2a07072ab2c8d191020ca5d                                                                                           1.2s
 => => sha256:d2876f169c021dd03855501cad6f7f8d06701774c8fbbff1b13e74b46f2ea550 250B / 250B                                                                                          0.9s
 => => extracting sha256:f2a111092025316a53c811d958b8c96faf9e98f6245c9a9cc1b7d3ff8936ac76                                                                                           0.1s
 => => extracting sha256:79f2dc6dd7d858f8963f236b2ab93a0f607fc2e3554e19e244b3c9db593c880b                                                                                           0.6s
 => => extracting sha256:d2876f169c021dd03855501cad6f7f8d06701774c8fbbff1b13e74b46f2ea550                                                                                           0.0s
 => [internal] load build context                                                                                                                                                   0.0s
 => => transferring context: 667B                                                                                                                                                   0.0s
 => [2/5] WORKDIR /app                                                                                                                                                              0.1s
 => [3/5] COPY requirements.txt .                                                                                                                                                   0.0s
 => [4/5] RUN pip install -r requirements.txt                                                                                                                                       2.1s
 => [5/5] COPY . .                                                                                                                                                                  0.0s 
 => exporting to image                                                                                                                                                              0.1s 
 => => exporting layers                                                                                                                                                             0.1s 
 => => writing image sha256:39b439b7bb9e1bb819e1270d26649c1becc60129a398b826bd543c543963d59e                                                                                        0.0s 
 => => naming to docker.io/library/flask-app                                                                                                                                        0.0s 
$                                                                                                                                                                                        
$ docker run -d -p 5000:5000 --name flask-container flask-app
6016cf5d5ac6c42a38b9e3a46e0993f438f87b5a8fea2feef0f17d25af201ec9
$ 
$ docker images
REPOSITORY   TAG       IMAGE ID       CREATED          SIZE
flask-app    latest    39b439b7bb9e   11 seconds ago   133MB
$ 
$ docker ps
CONTAINER ID   IMAGE       COMMAND           CREATED          STATUS          PORTS                                       NAMES
6016cf5d5ac6   flask-app   "python app.py"   14 seconds ago   Up 13 seconds   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   flask-container
$ 
$ curl http://localhost:5000
Hello from Flask inside Docker!$ 
$ 
$ docker stop flask-container
flask-container
$ docker ps -a
CONTAINER ID   IMAGE       COMMAND           CREATED          STATUS                       PORTS     NAMES
6016cf5d5ac6   flask-app   "python app.py"   52 seconds ago   Exited (137) 5 seconds ago             flask-container
$ 
$ docker rm flask-container
flask-container
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ 