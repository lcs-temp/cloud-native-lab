$ docker run -d -p 8080:80 --name hello-nginx nginx
Unable to find image 'nginx:latest' locally
latest: Pulling from library/nginx
38513bd72563: Already exists 
a0a6ab141558: Pull complete 
0e86847a3920: Pull complete 
1bace2083289: Pull complete 
89df300a082a: Pull complete 
35fb9ffa6621: Pull complete 
5545b08f9d26: Pull complete 
Digest: sha256:f547e3d0d5d02f7009737b284abc87d808e4252b42dceea361811e9fc606287f
Status: Downloaded newer image for nginx:latest
423c907630f28784313a554ccdaee0c3a2707b6f5264ac1ec2aadfe9e5602e36
$ docker images
REPOSITORY    TAG       IMAGE ID       CREATED          SIZE
flask-hello   v1        b386497db303   10 minutes ago   140MB
nginx         latest    9d0e6f6199dc   4 days ago       152MB
$ docker ps
CONTAINER ID   IMAGE     COMMAND                  CREATED          STATUS          PORTS                                   NAMES
423c907630f2   nginx     "/docker-entrypoint.…"   16 seconds ago   Up 15 seconds   0.0.0.0:8080->80/tcp, :::8080->80/tcp   hello-nginx
$ 
$ curl http://localhost:8080
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
html { color-scheme: light dark; }
body { width: 35em; margin: 0 auto;
font-family: Tahoma, Verdana, Arial, sans-serif; }
</style>
</head>
<body>
<h1>Welcome to nginx!</h1>
<p>If you see this page, the nginx web server is successfully installed and
working. Further configuration is required.</p>

<p>For online documentation and support please refer to
<a href="http://nginx.org/">nginx.org</a>.<br/>
Commercial support is available at
<a href="http://nginx.com/">nginx.com</a>.</p>

<p><em>Thank you for using nginx.</em></p>
</body>
</html>
$ 
$ docker stop hello-nginx
hello-nginx
$ 
$ docker ps -a
CONTAINER ID   IMAGE     COMMAND                  CREATED          STATUS                     PORTS     NAMES
423c907630f2   nginx     "/docker-entrypoint.…"   43 seconds ago   Exited (0) 8 seconds ago             hello-nginx
$ 
$ curl http://localhost:8080
curl: (7) Failed to connect to localhost port 8080 after 0 ms: Couldn't connect to server
$ 
$ docker start hello-nginx
hello-nginx
$ docker ps
CONTAINER ID   IMAGE     COMMAND                  CREATED              STATUS         PORTS                                   NAMES
423c907630f2   nginx     "/docker-entrypoint.…"   About a minute ago   Up 8 seconds   0.0.0.0:8080->80/tcp, :::8080->80/tcp   hello-nginx
$ 
$ curl http://localhost:8080
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
html { color-scheme: light dark; }
body { width: 35em; margin: 0 auto;
font-family: Tahoma, Verdana, Arial, sans-serif; }
</style>
</head>
<body>
<h1>Welcome to nginx!</h1>
<p>If you see this page, the nginx web server is successfully installed and
working. Further configuration is required.</p>

<p>For online documentation and support please refer to
<a href="http://nginx.org/">nginx.org</a>.<br/>
Commercial support is available at
<a href="http://nginx.com/">nginx.com</a>.</p>

<p><em>Thank you for using nginx.</em></p>
</body>
</html>
$ 