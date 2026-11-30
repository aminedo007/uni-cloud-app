import os
from flask import Flask, render_template
from models import announcements
from routes.news import news_bp
from routes.admin import admin_bp
from routes.departments import departments_bp

app = Flask(__name__)
app.secret_key = os.environ.get("SECRET_KEY", "dev-secret-change-me")
DATABASE_URL = os.environ.get("DATABASE_URL")

app.register_blueprint(news_bp)
app.register_blueprint(admin_bp)
app.register_blueprint(departments_bp)

@app.route("/")
def home():
    recent = announcements.get_recent(3)
    return render_template("index.html", announcements=recent)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)