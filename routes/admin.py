import os
from flask import Blueprint, render_template, request, redirect, session
from models import announcements

admin_bp = Blueprint("admin", __name__, url_prefix="/admin")

USERNAME = os.environ.get("ADMIN_USERNAME", "admin")
PASSWORD = os.environ.get("ADMIN_PASSWORD", "admin123")

CATEGORIES = ["General", "Academic", "Campus", "Event", "Scholarship"]

@admin_bp.route("/login", methods=["GET", "POST"])
def login():
    error = ""
    if request.method == "POST":
        if request.form["username"] == USERNAME and request.form["password"] == PASSWORD:
            session["admin"] = True
            return redirect("/admin/")
        error = "Wrong username or password"
    return render_template("admin_login.html", error=error)

@admin_bp.route("/logout")
def logout():
    session.clear()
    return redirect("/")

@admin_bp.route("/")
def dashboard():
    if not session.get("admin"):
        return redirect("/admin/login")
    return render_template("admin_dashboard.html", announcements=announcements.get_all())

@admin_bp.route("/add", methods=["GET", "POST"])
def add():
    if not session.get("admin"):
        return redirect("/admin/login")
    if request.method == "POST":
        announcements.create(request.form["title"], request.form["content"], request.form["category"])
        return redirect("/admin/")
    return render_template("admin_form.html", announcement=None, categories=CATEGORIES)

@admin_bp.route("/edit/<int:id>", methods=["GET", "POST"])
def edit(id):
    if not session.get("admin"):
        return redirect("/admin/login")
    if request.method == "POST":
        announcements.update(id, request.form["title"], request.form["content"], request.form["category"])
        return redirect("/admin/")
    return render_template("admin_form.html", announcement=announcements.get_by_id(id), categories=CATEGORIES)

@admin_bp.route("/delete/<int:id>", methods=["POST"])
def delete(id):
    if not session.get("admin"):
        return redirect("/admin/login")
    announcements.delete(id)
    return redirect("/admin/")