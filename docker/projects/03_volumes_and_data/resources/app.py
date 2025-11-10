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
