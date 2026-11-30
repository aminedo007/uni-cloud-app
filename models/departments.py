from db import query

def get_all():
    return query("SELECT * FROM departments ORDER BY name")