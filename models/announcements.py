from bd import query

def get_all():
    return query("SELECT * FROM announcements ORDER BY created_at DESC, id DESC")

def get_recent(limit=3):
    return query("SELECT * FROM announcements ORDER BY created_at DESC,id DESC LIMIT %s", (limit,))

def get_by_id(announcement_id):
    return query("SELECT * FROM announcements WHERE id = %s", (announcement_id,), one=True)