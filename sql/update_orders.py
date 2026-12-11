import sqlite3

db = "/var/lib/lora-gateway/gateway.db"

columns = {
    "target_lat": "REAL",
    "target_lon": "REAL",
    "target_level": "INTEGER",
    "target_size_m": "REAL",
    "target_area_label": "TEXT",
    "target_zx": "INTEGER",
    "target_zy": "INTEGER",
    "target_xtile": "INTEGER",
    "target_ytile": "INTEGER",
    "target_south": "REAL",
    "target_north": "REAL",
    "target_west": "REAL",
    "target_east": "REAL",
    "target_bst_xy": "TEXT"
}

with sqlite3.connect(db) as conn:
    existing = {
        row[1] for row in
        conn.execute("PRAGMA table_info(orders)")
    }

    if not existing:
        raise RuntimeError("orders table not found")

    for name, dtype in columns.items():
        if name not in existing:
            conn.execute(
                f"ALTER TABLE orders ADD COLUMN {name} {dtype}"
            )
            print("Added:", name)

    print("Database update completed.")
