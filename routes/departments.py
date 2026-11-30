from flask import Blueprint, render_template
from models import departments

departments_bp = Blueprint("departments", __name__, url_prefix="/departments")

@departments_bp.route("/")
def list_departments():
    items = departments.get_all()
    return render_template("departments.html", departments=items)