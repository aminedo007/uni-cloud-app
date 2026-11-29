import os
from flask import Flask, render_template
from routes.news import news_bp

app = Flask(__name__)
app.register_blueprint(news_bp)
DATABASE_URL = os.environ.get("DATABASE_URL")

@app.route("/")
def home():
    return render_template("index.html", announcements=[])

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)