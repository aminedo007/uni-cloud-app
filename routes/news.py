from flask import Blueprint, render_template, abort
from models import announcements

news_bp = Blueprint("news", __name__, url_prefix="/announcements")

@news_bp.route("/")
def list_news():
    items = announcements.get_all()
    return render_template("news.html", announcements=items)

@news_bp.route("/<int:announcement_id>")
def news_detail(announcement_id):
    item = announcements.get_by_id(announcement_id)
    if item is None:
        abort(404)
    return render_template("news_detail.html", announcement=item)