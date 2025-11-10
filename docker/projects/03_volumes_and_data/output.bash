$ ls
todo-api  workspace
$ 
$ cd todo-api/
$ ls
Dockerfile  app.py  requirements.txt
$ cat app.py 
from flask import Flask, request, jsonify
import sqlite3
import os

app = Flask(__name__)
DB_PATH = '/app/data/todo.db'  # database inside /app/data (mounted volume)

def init_db():
    os.makedirs('/app/data', exist_ok=True)
    conn = sqlite3.connect(DB_PATH)
    c = conn.cursor()
    c.execute('CREATE TABLE IF NOT EXISTS todos (id INTEGER PRIMARY KEY AUTOINCREMENT, task TEXT)')
    conn.commit()
    conn.close()

@app.route('/add', methods=['POST'])
def add_todo():
    task = request.json.get('task')
    conn = sqlite3.connect(DB_PATH)
    c = conn.cursor()
    c.execute('INSERT INTO todos (task) VALUES (?)', (task,))
    conn.commit()
    conn.close()
    return jsonify({'message': 'Task added'}), 201

@app.route('/list', methods=['GET'])
def list_todos():
    conn = sqlite3.connect(DB_PATH)
    c = conn.cursor()
    c.execute('SELECT * FROM todos')
    rows = c.fetchall()
    conn.close()
    return jsonify([{'id': r[0], 'task': r[1]} for r in rows])

if __name__ == '__main__':
    init_db()
    app.run(host='0.0.0.0', port=5000)

$ 
$ cat requirements.txt 
flask==2.0.3

$ vi requirements.txt 
$ cat requirements.txt 
Flask==3.0.3
$ 
$ cat Dockerfile 
FROM python:3.9-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python", "app.py"]

$ docker run -d -p 5000:5000 --name todo-persist -v todo_data:/app/data todo-api
Unable to find image 'todo-api:latest' locally
docker: Error response from daemon: pull access denied for todo-api, repository does not exist or may require 'docker login': denied: requested access to the resource is denied.
See 'docker run --help'.
$ 
$ docker build -t todo-api .
[+] Building 33.1s (10/10) FINISHED                                                                                                                                       docker:default
 => [internal] load build definition from Dockerfile                                                                                                                                0.0s
 => => transferring dockerfile: 180B                                                                                                                                                0.0s
 => [internal] load metadata for docker.io/library/python:3.9-slim                                                                                                                 30.3s
 => [internal] load .dockerignore                                                                                                                                                   0.0s
 => => transferring context: 2B                                                                                                                                                     0.0s
 => [1/5] FROM docker.io/library/python:3.9-slim@sha256:2d97f6910b16bd338d3060f261f53f144965f755599aab1acda1e13cf1731b1b                                                            0.0s
 => [internal] load build context                                                                                                                                                   0.0s
 => => transferring context: 116B                                                                                                                                                   0.0s
 => CACHED [2/5] WORKDIR /app                                                                                                                                                       0.0s
 => [3/5] COPY requirements.txt .                                                                                                                                                   0.0s
 => [4/5] RUN pip install -r requirements.txt                                                                                                                                       2.6s
 => [5/5] COPY . .                                                                                                                                                                  0.0s 
 => exporting to image                                                                                                                                                              0.1s 
 => => exporting layers                                                                                                                                                             0.1s 
 => => writing image sha256:cb8da45f48cc93aa738e67229de0f8a5653241625c771e15c38425e307363308                                                                                        0.0s 
 => => naming to docker.io/library/todo-api                                                                                                                                         0.0s 
$                                                                                                                                                                                        
$ docker run -d -p 5000:5000 --name todo-test todo-api
796f861a4c86078fd40c3400bc4f4d3b632a5976dd42bb016919a33cf8d5c444
$ 
$ docker images
REPOSITORY   TAG       IMAGE ID       CREATED          SIZE
todo-api     latest    cb8da45f48cc   11 seconds ago   133MB
$ 
$ docker ps
CONTAINER ID   IMAGE      COMMAND           CREATED         STATUS         PORTS                                       NAMES
796f861a4c86   todo-api   "python app.py"   7 seconds ago   Up 6 seconds   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   todo-test
$ 
$ curl -X POST -H "Content-Type: application/json" -d '{"task": "Buy milk"}' http://localhost:5000/add
{"message":"Task added"}
$ 
$ curl http://localhost:5000/list
[{"id":1,"task":"Buy milk"}]
$ curl -X POST -H "Content-Type: application/json" -d '{"task": "Play cricket"}' http://localhost:5000/add
{"message":"Task added"}
$ curl http://localhost:5000/list
[{"id":1,"task":"Buy milk"},{"id":2,"task":"Play cricket"}]
$ 
$ docker rm -f todo-test
todo-test
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ 
$ docker run -d -p 5000:5000 --name todo-test todo-api
4aa035ef2cde24172265cc796cad838756dcd44a6758741612878a89e337e77e
$ 
$ docker ps
CONTAINER ID   IMAGE      COMMAND           CREATED         STATUS         PORTS                                       NAMES
4aa035ef2cde   todo-api   "python app.py"   4 seconds ago   Up 3 seconds   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   todo-test
$ 
$ curl http://localhost:5000/list
[]
$ 
$ docker rm 4aa                                                                 
Error response from daemon: cannot remove container "/todo-test": container is running: stop the container before removing or force remove
$ docker stop 4aa
4aa
$ docker rm 4aa
4aa
$ 
$ docker run -d -p 5000:5000 --name todo-persist -v todo_data:/app/data todo-api
6461d11e80626d70803d591581b91434df6024eee9dc559a9ec40e06f9f2effc
$ 
$ docker ps
CONTAINER ID   IMAGE      COMMAND           CREATED         STATUS         PORTS                                       NAMES
6461d11e8062   todo-api   "python app.py"   3 seconds ago   Up 3 seconds   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   todo-persist
$ 
$ curl -X POST -H "Content-Type: application/json" -d '{"task": "Read a book"}' http://localhost:5000/add
{"message":"Task added"}
$ 
$ curl -X POST -H "Content-Type: application/json" -d '{"task": "Play cricket"}' http://localhost:5000/add
{"message":"Task added"}
$ 
$ curl http://localhost:5000/list
[{"id":1,"task":"Read a book"},{"id":2,"task":"Play cricket"}]
$ 
$ docker volume ls
DRIVER    VOLUME NAME
local     todo_data
$ 
$ docker rm -f todo-persist
todo-persist
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run -d -p 5000:5000 --name todo-persist -v todo_data:/app/data todo-api
5f82e5f7c0a9dc1edc9318977a5c5b59e121b64c51def24ee9493e011e0e08e5
$ 
$ docker ps   
CONTAINER ID   IMAGE      COMMAND           CREATED         STATUS         PORTS                                       NAMES
5f82e5f7c0a9   todo-api   "python app.py"   5 seconds ago   Up 4 seconds   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   todo-persist
$ curl http://localhost:5000/list
[{"id":1,"task":"Read a book"},{"id":2,"task":"Play cricket"}]
$ 
$ docker volume ls
DRIVER    VOLUME NAME
local     todo_data
$ 
$ docker volume inspect todo_data
[
    {
        "CreatedAt": "2025-11-03T14:58:29Z",
        "Driver": "local",
        "Labels": null,
        "Mountpoint": "/var/lib/docker/volumes/todo_data/_data",
        "Name": "todo_data",
        "Options": null,
        "Scope": "local"
    }
]
$ 
$ ls
Dockerfile  app.py  requirements.txt
$ mkdir data
$ ls
Dockerfile  app.py  data  requirements.txt
$ 
$ docker run -d -p 5000:5000 --name todo-bind -v $(pwd)/data:/app/data todo-api
5b882d41e6754d620e8887d61ccfdea4414d3e7be399057a34212fa3c42cd3a9
docker: Error response from daemon: driver failed programming external connectivity on endpoint todo-bind (bf1836d164014b3d155ed7ca9b9b72e72f85666e5fa7f05ac96235adfb0f6b76): Bind for 0.0.0.0:5000 failed: port is already allocated.
$ 
$ docker run -d -p 6000:5000 --name todo-bind -v $(pwd)/data:/app/data todo-api
docker: Error response from daemon: Conflict. The container name "/todo-bind" is already in use by container "5b882d41e6754d620e8887d61ccfdea4414d3e7be399057a34212fa3c42cd3a9". You have to remove (or rename) that container to be able to reuse that name.
See 'docker run --help'.
$ 
$ docker ps 
CONTAINER ID   IMAGE      COMMAND           CREATED         STATUS         PORTS                                       NAMES
5f82e5f7c0a9   todo-api   "python app.py"   5 minutes ago   Up 5 minutes   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   todo-persist
$ docker stop todo-persist
todo-persist
$ 
$ docker run -d -p 5000:5000 --name todo-bind -v $(pwd)/data:/app/data todo-api
docker: Error response from daemon: Conflict. The container name "/todo-bind" is already in use by container "5b882d41e6754d620e8887d61ccfdea4414d3e7be399057a34212fa3c42cd3a9". You have to remove (or rename) that container to be able to reuse that name.
See 'docker run --help'.
$ docker ps -a
CONTAINER ID   IMAGE      COMMAND           CREATED         STATUS                        PORTS     NAMES
5b882d41e675   todo-api   "python app.py"   5 minutes ago   Created                                 todo-bind
5f82e5f7c0a9   todo-api   "python app.py"   6 minutes ago   Exited (137) 44 seconds ago             todo-persist
$ docker rm -f 5b88
5b88
$ 
$ docker run -d -p 5000:5000 --name todo-bind -v $(pwd)/data:/app/data todo-api
c19159d02f62e509727c24ea464063e3ba8f214cf7c4dddd90cf57d9053a5db8
$ 
$ docker ps
CONTAINER ID   IMAGE      COMMAND           CREATED         STATUS         PORTS                                       NAMES
c19159d02f62   todo-api   "python app.py"   3 seconds ago   Up 3 seconds   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   todo-bind
$ 
$ ls data/
todo.db
$ curl -X POST -H "Content-Type: application/json" -d '{"task": "Buy milk"}' http://localhost:5000/add
{"message":"Task added"}
$ 
$ curl -X POST -H "Content-Type: application/json" -d '{"task": "Play cricket"}' http://localhost:5000/add
{"message":"Task added"}
$ 
$ curl http://localhost:5000/list
[{"id":1,"task":"Buy milk"},{"id":2,"task":"Play cricket"}]
$ 
$ cat data/todo.db 
���%Play crickette_sequencesqlite_sequenceCREATE TABLE sqlite_sequence(name,seq)[�tabletodostodosCREATE TABLE todos (id INTEGER PRIMARY KEY AUTOINCREMENT, task TEXT)
��      todos$  Buy milk
$ 
$ docker rm -f todo-bind
todo-bind
$ 
$ docker ps
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
$ docker run -d -p 5000:5000 --name todo-bind2 -v $(pwd)/data:/app/data todo-api
395cdd3c2d79440315baf3da6005acad07a1c46e5099f806248605193e936f37
$ 
$ docker ps
CONTAINER ID   IMAGE      COMMAND           CREATED         STATUS         PORTS                                       NAMES
395cdd3c2d79   todo-api   "python app.py"   5 seconds ago   Up 5 seconds   0.0.0.0:5000->5000/tcp, :::5000->5000/tcp   todo-bind2
$ curl http://localhost:5000/list
[{"id":1,"task":"Buy milk"},{"id":2,"task":"Play cricket"}]
$ 
$ docker rm -f todo-bind2
todo-bind2
$ 
$ docker volume rm todo_data
Error response from daemon: remove todo_data: volume is in use - [5f82e5f7c0a9dc1edc9318977a5c5b59e121b64c51def24ee9493e011e0e08e5]
$ docker rm $(docker ps -aq)
5f82e5f7c0a9
$ docker volume rm todo_data
todo_data
$ 
$ 