from db import query, execute

def get_all():
    return query("SELECT * FROM announcements ORDER BY created_at DESC, id DESC")

def get_recent(limit=3):
    return query("SELECT * FROM announcements ORDER BY created_at DESC, id DESC LIMIT %s", (limit,))

def get_by_id(announcement_id):
    return query("SELECT * FROM announcements WHERE id = %s", (announcement_id,), one=True)

def create(title, content, category):
    execute("INSERT INTO announcements (title, content, category) VALUES (%s, %s, %s)", (title, content, category))

def update(announcement_id, title, content, category):
    execute("UPDATE announcements SET title = %s, content = %s, category = %s WHERE id = %s", (title, content, category, announcement_id))

def delete(announcement_id):
    execute("DELETE FROM announcements WHERE id = %s", (announcement_id,))