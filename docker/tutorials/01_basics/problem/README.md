Sure — here’s the same content rewritten cleanly in Markdown (no emojis, ready to copy-paste as your `cloud-native-lab/docker/tutorials/
# Docker Foundation Problem 01: Flask Compatibility Issue

## Objective

Demonstrate how dependency mismatches can cause runtime errors by intentionally breaking a Flask app using incompatible versions of Flask and Jinja2 in a Python 3.12 environment.

---

## Project Structure

```
cloud-native-lab/
└── docker/
    └── tutorials/
        └── 01_problem/
            ├── app.py
            ├── requirements.txt
            └── README.md
```

---

## Prerequisites

* Python 3.12
* `python3-venv` package installed
* Basic familiarity with Flask

---

## Steps to Reproduce

### 1. Create the directory and navigate into it

```bash
mkdir -p ~/docker-labs/foundation/problem
cd ~/docker-labs/foundation/problem
```

### 2. Create and activate a virtual environment

```bash
python3 -m venv venv
source venv/bin/activate
```

If you encounter the error:

```
ensurepip is not available
```

Install the missing package:

```bash
sudo apt install python3.12-venv
```

Then recreate the virtual environment.

---

### 3. Create the Flask application

Create a file named `app.py` with the following content:

```python
from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return "Hello from Flask!"

if __name__ == "__main__":
    app.run(host="0.0.0.0")
```

---

### 4. Install Flask (latest version)

```bash
pip install flask==3.0.3
```

Run the app:

```bash
python app.py
```

Expected output:

```
* Running on http://127.0.0.1:5000
```

The app works successfully.

---

### 5. Downgrade Flask to an older version

Now intentionally cause a compatibility issue:

```bash
pip install "flask==1.1.2"
python app.py
```

Expected error:

```
ImportError: cannot import name 'escape' from 'jinja2'
```

---

## Explanation

* Flask 1.1.2 expects the `escape` function to be imported from `jinja2`.
* Newer Jinja2 versions (>=3.1) removed that function.
* Therefore, Flask 1.1.2 with Jinja2 >=3.1 is incompatible.
* Upgrading Flask or downgrading Jinja2 resolves the issue.

---

## Fix

**Option 1 – Downgrade Jinja2 to a compatible version:**

```bash
pip install "jinja2<3.1.0"
```

**Option 2 – Upgrade Flask:**

```bash
pip install "flask==3.0.3"
```

---

## Final `requirements.txt`

```txt
flask==3.0.3
jinja2==3.1.6
werkzeug==3.1.3
itsdangerous==2.2.0
click==8.3.0
```

---

## Summary

| Component | Version | Status                  |
| --------- | ------- | ----------------------- |
| Python    | 3.12    | Supported               |
| Flask     | 1.1.2   | Broken with Jinja2 ≥3.1 |
| Flask     | 3.0.3   | Works fine              |
| Jinja2    | 3.1.6   | Works fine              |

---

## Learning Takeaway

Dependency mismatches are common in Python projects.
Always define version constraints in `requirements.txt` to ensure consistent and reproducible builds.
Never rely on unpinned dependencies when packaging or containerizing applications.

---

Would you like me to also give you the short `terminal.bash` script (for `docker/resources/01_problem/`) that reproduces these steps automatically?
