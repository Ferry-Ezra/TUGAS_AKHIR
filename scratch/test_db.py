import sys
import os
from flask import Flask
from flask_mysqldb import MySQL

app = Flask(__name__)
app.config['MYSQL_HOST']           = 'localhost'
app.config['MYSQL_USER']           = 'root'
app.config['MYSQL_PASSWORD']       = ''
app.config['MYSQL_DB']             = 'tugas_akhir'
app.config['MYSQL_CURSORCLASS']    = 'DictCursor'

mysql = MySQL(app)

with app.app_context():
    try:
        cur = mysql.connection.cursor()
        cur.execute("SELECT 1")
        res = cur.fetchone()
        print("Success connection:", res)
        
        # Check tables
        cur.execute("SHOW TABLES")
        tables = cur.fetchall()
        print("Tables in database:")
        for t in tables:
            print(t)
        cur.close()
    except Exception as e:
        print("Connection failed:", e)
