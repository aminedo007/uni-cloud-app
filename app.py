import os
from flask import Flask, render_template

app = Flask(__name__)
DATABASE_URL = os.environ.get("DATABASE_URL")

@app.route("/")
def home():
    return render_template("index.html", announcements=[])

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
