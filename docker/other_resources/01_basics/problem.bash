$ pwd
/root/docker-labs/foundation/problem
$ apt update
Get:1 https://download.docker.com/linux/ubuntu jammy InRelease [48.5 kB]
Get:2 http://archive.ubuntu.com/ubuntu noble InRelease [256 kB]                                                                          
Get:3 http://security.ubuntu.com/ubuntu noble-security InRelease [126 kB]                              
Get:4 https://download.docker.com/linux/ubuntu jammy/stable amd64 Packages [70.3 kB]
Get:5 http://archive.ubuntu.com/ubuntu noble-updates InRelease [126 kB]
Get:6 http://archive.ubuntu.com/ubuntu noble-backports InRelease [126 kB]
Get:7 http://security.ubuntu.com/ubuntu noble-security/multiverse amd64 Packages [33.1 kB]
Get:8 http://security.ubuntu.com/ubuntu noble-security/universe amd64 Packages [1170 kB]
Get:9 http://archive.ubuntu.com/ubuntu noble/universe amd64 Packages [19.3 MB]
Get:10 http://security.ubuntu.com/ubuntu noble-security/main amd64 Packages [1599 kB]
Get:11 http://security.ubuntu.com/ubuntu noble-security/restricted amd64 Packages [2638 kB]
Get:12 http://archive.ubuntu.com/ubuntu noble/restricted amd64 Packages [117 kB]           
Get:13 http://archive.ubuntu.com/ubuntu noble/main amd64 Packages [1808 kB]
Get:14 http://archive.ubuntu.com/ubuntu noble/multiverse amd64 Packages [331 kB]
Get:15 http://archive.ubuntu.com/ubuntu noble-updates/multiverse amd64 Packages [35.9 kB]
Get:16 http://archive.ubuntu.com/ubuntu noble-updates/restricted amd64 Packages [2824 kB]
Get:17 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 Packages [1992 kB]
Get:18 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 Packages [1939 kB]
Get:19 http://archive.ubuntu.com/ubuntu noble-backports/universe amd64 Packages [33.9 kB]
Get:20 http://archive.ubuntu.com/ubuntu noble-backports/main amd64 Packages [49.4 kB]
Fetched 34.6 MB in 3s (10.4 MB/s)                           
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
267 packages can be upgraded. Run 'apt list --upgradable' to see them.
$ apt install -y python3-venv
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
The following additional packages will be installed:
  libpython3-dev libpython3-stdlib libpython3.12-dev libpython3.12-minimal libpython3.12-stdlib libpython3.12t64 python3 python3-dev python3-minimal python3-pip python3-pip-whl
  python3-pkg-resources python3-setuptools python3-setuptools-whl python3.12 python3.12-dev python3.12-minimal python3.12-venv
Suggested packages:
  python3-doc python3-tk python-setuptools-doc python3.12-doc binfmt-support
The following NEW packages will be installed:
  python3-pip-whl python3-setuptools-whl python3-venv python3.12-venv
The following packages will be upgraded:
  libpython3-dev libpython3-stdlib libpython3.12-dev libpython3.12-minimal libpython3.12-stdlib libpython3.12t64 python3 python3-dev python3-minimal python3-pip python3-pkg-resources
  python3-setuptools python3.12 python3.12-dev python3.12-minimal
15 upgraded, 4 newly installed, 0 to remove and 252 not upgraded.
Need to get 18.8 MB of archives.
After this operation, 2887 kB of additional disk space will be used.
Get:1 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 python3.12-dev amd64 3.12.3-1ubuntu0.8 [498 kB]
Get:2 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 python3.12 amd64 3.12.3-1ubuntu0.8 [651 kB]
Get:3 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 libpython3-dev amd64 3.12.3-0ubuntu2 [10.3 kB]
Get:4 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 python3-dev amd64 3.12.3-0ubuntu2 [26.7 kB]
Get:5 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 python3-minimal amd64 3.12.3-0ubuntu2 [27.4 kB]
Get:6 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 python3 amd64 3.12.3-0ubuntu2 [23.0 kB]
Get:7 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 libpython3.12-dev amd64 3.12.3-1ubuntu0.8 [5677 kB]
Get:8 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 libpython3.12t64 amd64 3.12.3-1ubuntu0.8 [2355 kB]
Get:9 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 python3.12-minimal amd64 3.12.3-1ubuntu0.8 [2334 kB]
Get:10 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 libpython3.12-stdlib amd64 3.12.3-1ubuntu0.8 [2068 kB]
Get:11 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 libpython3.12-minimal amd64 3.12.3-1ubuntu0.8 [836 kB]
Get:12 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 libpython3-stdlib amd64 3.12.3-0ubuntu2 [10.0 kB]
Get:13 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 python3-setuptools all 68.1.2-2ubuntu1.2 [397 kB]
Get:14 http://archive.ubuntu.com/ubuntu noble-updates/main amd64 python3-pkg-resources all 68.1.2-2ubuntu1.2 [168 kB]
Get:15 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 python3-pip all 24.0+dfsg-1ubuntu1.3 [1320 kB]
Get:16 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 python3-pip-whl all 24.0+dfsg-1ubuntu1.3 [1707 kB]
Get:17 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 python3-setuptools-whl all 68.1.2-2ubuntu1.2 [716 kB]
Get:18 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 python3.12-venv amd64 3.12.3-1ubuntu0.8 [5678 B]
Get:19 http://archive.ubuntu.com/ubuntu noble-updates/universe amd64 python3-venv amd64 3.12.3-0ubuntu2 [1034 B]
Fetched 18.8 MB in 1s (29.8 MB/s)
debconf: delaying package configuration, since apt-utils is not installed
(Reading database ... 93828 files and directories currently installed.)
Preparing to unpack .../python3.12-dev_3.12.3-1ubuntu0.8_amd64.deb ...
Unpacking python3.12-dev (3.12.3-1ubuntu0.8) over (3.12.3-1ubuntu0.1) ...
Preparing to unpack .../python3.12_3.12.3-1ubuntu0.8_amd64.deb ...
Unpacking python3.12 (3.12.3-1ubuntu0.8) over (3.12.3-1ubuntu0.1) ...
Preparing to unpack .../libpython3-dev_3.12.3-0ubuntu2_amd64.deb ...
Unpacking libpython3-dev:amd64 (3.12.3-0ubuntu2) over (3.12.3-0ubuntu1) ...
Preparing to unpack .../python3-dev_3.12.3-0ubuntu2_amd64.deb ...
Unpacking python3-dev (3.12.3-0ubuntu2) over (3.12.3-0ubuntu1) ...
Preparing to unpack .../python3-minimal_3.12.3-0ubuntu2_amd64.deb ...
Unpacking python3-minimal (3.12.3-0ubuntu2) over (3.12.3-0ubuntu1) ...
Setting up python3-minimal (3.12.3-0ubuntu2) ...
(Reading database ... 93828 files and directories currently installed.)
Preparing to unpack .../00-python3_3.12.3-0ubuntu2_amd64.deb ...
Unpacking python3 (3.12.3-0ubuntu2) over (3.12.3-0ubuntu1) ...
Preparing to unpack .../01-libpython3.12-dev_3.12.3-1ubuntu0.8_amd64.deb ...
Unpacking libpython3.12-dev:amd64 (3.12.3-1ubuntu0.8) over (3.12.3-1ubuntu0.1) ...
Preparing to unpack .../02-libpython3.12t64_3.12.3-1ubuntu0.8_amd64.deb ...
Unpacking libpython3.12t64:amd64 (3.12.3-1ubuntu0.8) over (3.12.3-1ubuntu0.1) ...
Preparing to unpack .../03-python3.12-minimal_3.12.3-1ubuntu0.8_amd64.deb ...
Unpacking python3.12-minimal (3.12.3-1ubuntu0.8) over (3.12.3-1ubuntu0.1) ...
Preparing to unpack .../04-libpython3.12-stdlib_3.12.3-1ubuntu0.8_amd64.deb ...
Unpacking libpython3.12-stdlib:amd64 (3.12.3-1ubuntu0.8) over (3.12.3-1ubuntu0.1) ...
Preparing to unpack .../05-libpython3.12-minimal_3.12.3-1ubuntu0.8_amd64.deb ...
Unpacking libpython3.12-minimal:amd64 (3.12.3-1ubuntu0.8) over (3.12.3-1ubuntu0.1) ...
Preparing to unpack .../06-libpython3-stdlib_3.12.3-0ubuntu2_amd64.deb ...
Unpacking libpython3-stdlib:amd64 (3.12.3-0ubuntu2) over (3.12.3-0ubuntu1) ...
Preparing to unpack .../07-python3-setuptools_68.1.2-2ubuntu1.2_all.deb ...
Unpacking python3-setuptools (68.1.2-2ubuntu1.2) over (68.1.2-2ubuntu1) ...
Preparing to unpack .../08-python3-pkg-resources_68.1.2-2ubuntu1.2_all.deb ...
Unpacking python3-pkg-resources (68.1.2-2ubuntu1.2) over (68.1.2-2ubuntu1) ...
Preparing to unpack .../09-python3-pip_24.0+dfsg-1ubuntu1.3_all.deb ...
Unpacking python3-pip (24.0+dfsg-1ubuntu1.3) over (24.0+dfsg-1ubuntu1) ...
Selecting previously unselected package python3-pip-whl.
Preparing to unpack .../10-python3-pip-whl_24.0+dfsg-1ubuntu1.3_all.deb ...
Unpacking python3-pip-whl (24.0+dfsg-1ubuntu1.3) ...
Selecting previously unselected package python3-setuptools-whl.
Preparing to unpack .../11-python3-setuptools-whl_68.1.2-2ubuntu1.2_all.deb ...
Unpacking python3-setuptools-whl (68.1.2-2ubuntu1.2) ...
Selecting previously unselected package python3.12-venv.
Preparing to unpack .../12-python3.12-venv_3.12.3-1ubuntu0.8_amd64.deb ...
Unpacking python3.12-venv (3.12.3-1ubuntu0.8) ...
Selecting previously unselected package python3-venv.
Preparing to unpack .../13-python3-venv_3.12.3-0ubuntu2_amd64.deb ...
Unpacking python3-venv (3.12.3-0ubuntu2) ...
Setting up python3-setuptools-whl (68.1.2-2ubuntu1.2) ...
Setting up python3-pip-whl (24.0+dfsg-1ubuntu1.3) ...
Setting up libpython3.12-minimal:amd64 (3.12.3-1ubuntu0.8) ...
Setting up python3.12-minimal (3.12.3-1ubuntu0.8) ...
Setting up libpython3.12-stdlib:amd64 (3.12.3-1ubuntu0.8) ...
Setting up python3.12 (3.12.3-1ubuntu0.8) ...
Setting up libpython3.12t64:amd64 (3.12.3-1ubuntu0.8) ...
Setting up libpython3-stdlib:amd64 (3.12.3-0ubuntu2) ...
Setting up python3.12-venv (3.12.3-1ubuntu0.8) ...
Setting up python3 (3.12.3-0ubuntu2) ...
Setting up libpython3.12-dev:amd64 (3.12.3-1ubuntu0.8) ...
Setting up python3-venv (3.12.3-0ubuntu2) ...
Setting up python3.12-dev (3.12.3-1ubuntu0.8) ...
Setting up python3-pkg-resources (68.1.2-2ubuntu1.2) ...
Setting up libpython3-dev:amd64 (3.12.3-0ubuntu2) ...
Setting up python3-setuptools (68.1.2-2ubuntu1.2) ...
Setting up python3-dev (3.12.3-0ubuntu2) ...
Setting up python3-pip (24.0+dfsg-1ubuntu1.3) ...
Processing triggers for systemd (255.4-1ubuntu8.2) ...
Processing triggers for libc-bin (2.39-0ubuntu8.2) ...
$ 
$ cd ~/docker-labs/foundation/problem/
$ python3 -m venv venv
$ ls
venv
$ source venv/bin/activate
(venv) $ pip install flask==2.2.5
Collecting flask==2.2.5
  Downloading Flask-2.2.5-py3-none-any.whl.metadata (3.9 kB)
Collecting Werkzeug>=2.2.2 (from flask==2.2.5)
  Downloading werkzeug-3.1.3-py3-none-any.whl.metadata (3.7 kB)
Collecting Jinja2>=3.0 (from flask==2.2.5)
  Downloading jinja2-3.1.6-py3-none-any.whl.metadata (2.9 kB)
Collecting itsdangerous>=2.0 (from flask==2.2.5)
  Downloading itsdangerous-2.2.0-py3-none-any.whl.metadata (1.9 kB)
Collecting click>=8.0 (from flask==2.2.5)
  Downloading click-8.3.0-py3-none-any.whl.metadata (2.6 kB)
Collecting MarkupSafe>=2.0 (from Jinja2>=3.0->flask==2.2.5)
  Downloading markupsafe-3.0.3-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl.metadata (2.7 kB)
Downloading Flask-2.2.5-py3-none-any.whl (101 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 101.8/101.8 kB 4.8 MB/s eta 0:00:00
Downloading click-8.3.0-py3-none-any.whl (107 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 107.3/107.3 kB 20.1 MB/s eta 0:00:00
Downloading itsdangerous-2.2.0-py3-none-any.whl (16 kB)
Downloading jinja2-3.1.6-py3-none-any.whl (134 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 134.9/134.9 kB 25.3 MB/s eta 0:00:00
Downloading werkzeug-3.1.3-py3-none-any.whl (224 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 224.5/224.5 kB 41.0 MB/s eta 0:00:00
Downloading markupsafe-3.0.3-cp312-cp312-manylinux2014_x86_64.manylinux_2_17_x86_64.manylinux_2_28_x86_64.whl (22 kB)
Installing collected packages: MarkupSafe, itsdangerous, click, Werkzeug, Jinja2, flask
Successfully installed Jinja2-3.1.6 MarkupSafe-3.0.3 Werkzeug-3.1.3 click-8.3.0 flask-2.2.5 itsdangerous-2.2.0
(venv) $ 
(venv) $ ls
venv
(venv) $ ls venv/
bin  include  lib  lib64  pyvenv.cfg
(venv) $ vi app.py
(venv) $ python app.py
 * Serving Flask app 'app'
 * Debug mode: off
WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
 * Running on all addresses (0.0.0.0)
 * Running on http://127.0.0.1:5000
 * Running on http://172.16.4.5:5000
Press CTRL+C to quit
^C(venv) $ python app.py
 * Serving Flask app 'app'
 * Debug mode: off
WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
 * Running on all addresses (0.0.0.0)
 * Running on http://127.0.0.1:5000
 * Running on http://172.16.4.5:5000
Press CTRL+C to quit
127.0.0.1 - - [02/Nov/2025 17:23:45] "GET / HTTP/1.1" 200 -
(venv) $ pip install flask==3.0.3.3
Collecting flask==3.0.3
  Downloading flask-3.0.3-py3-none-any.whl.metadata (3.2 kB)
Requirement already satisfied: Werkzeug>=3.0.0 in ./venv/lib/python3.12/site-packages (from flask==3.0.3) (3.1.3)
Requirement already satisfied: Jinja2>=3.1.2 in ./venv/lib/python3.12/site-packages (from flask==3.0.3) (3.1.6)
Requirement already satisfied: itsdangerous>=2.1.2 in ./venv/lib/python3.12/site-packages (from flask==3.0.3) (2.2.0)
Requirement already satisfied: click>=8.1.3 in ./venv/lib/python3.12/site-packages (from flask==3.0.3) (8.3.0)
Collecting blinker>=1.6.2 (from flask==3.0.3)
  Downloading blinker-1.9.0-py3-none-any.whl.metadata (1.6 kB)
Requirement already satisfied: MarkupSafe>=2.0 in ./venv/lib/python3.12/site-packages (from Jinja2>=3.1.2->flask==3.0.3) (3.0.3)
Downloading flask-3.0.3-py3-none-any.whl (101 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 101.7/101.7 kB 4.9 MB/s eta 0:00:00
Downloading blinker-1.9.0-py3-none-any.whl (8.5 kB)
Installing collected packages: blinker, flask
  Attempting uninstall: flask
    Found existing installation: Flask 2.2.5
    Uninstalling Flask-2.2.5:
      Successfully uninstalled Flask-2.2.5
Successfully installed blinker-1.9.0 flask-3.0.3
(venv) $ python app.py
 * Serving Flask app 'app'
 * Debug mode: off
WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
 * Running on all addresses (0.0.0.0)
 * Running on http://127.0.0.1:5000
 * Running on http://172.16.4.5:5000
Press CTRL+C to quit
^C(venv) $ 
(venv) $ pip install "flask==1.1.2"
Collecting flask==1.1.2
  Downloading Flask-1.1.2-py2.py3-none-any.whl.metadata (4.6 kB)
Requirement already satisfied: Werkzeug>=0.15 in ./venv/lib/python3.12/site-packages (from flask==1.1.2) (3.1.3)
Requirement already satisfied: Jinja2>=2.10.1 in ./venv/lib/python3.12/site-packages (from flask==1.1.2) (3.1.6)
Requirement already satisfied: itsdangerous>=0.24 in ./venv/lib/python3.12/site-packages (from flask==1.1.2) (2.2.0)
Requirement already satisfied: click>=5.1 in ./venv/lib/python3.12/site-packages (from flask==1.1.2) (8.3.0)
Requirement already satisfied: MarkupSafe>=2.0 in ./venv/lib/python3.12/site-packages (from Jinja2>=2.10.1->flask==1.1.2) (3.0.3)
Downloading Flask-1.1.2-py2.py3-none-any.whl (94 kB)
   ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 94.6/94.6 kB 4.9 MB/s eta 0:00:00
Installing collected packages: flask
  Attempting uninstall: flask
    Found existing installation: Flask 3.0.3
    Uninstalling Flask-3.0.3:
      Successfully uninstalled Flask-3.0.3
Successfully installed flask-1.1.2
(venv) $ python app.py
Traceback (most recent call last):
  File "/root/docker-labs/foundation/problem/app.py", line 1, in <module>
    from flask import Flask
  File "/root/docker-labs/foundation/problem/venv/lib/python3.12/site-packages/flask/__init__.py", line 14, in <module>
    from jinja2 import escape
ImportError: cannot import name 'escape' from 'jinja2' (/root/docker-labs/foundation/problem/venv/lib/python3.12/site-packages/jinja2/__init__.py)
(venv) $ 