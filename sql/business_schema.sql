PRAGMA journal_mode=WAL;
PRAGMA busy_timeout=5000;

CREATE TABLE IF NOT EXISTS item_master (
    item_code TEXT PRIMARY KEY,
    item_name TEXT NOT NULL,
    category TEXT NOT NULL,
    unit TEXT DEFAULT '個',
    display_order INTEGER DEFAULT 100
);

CREATE TABLE IF NOT EXISTS orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id TEXT UNIQUE NOT NULL,
    requester_node TEXT,
    target_area TEXT,
    target_lat REAL,
    target_lon REAL,
    target_level INTEGER,
    target_size_m REAL,
    target_area_label TEXT,
    target_zx INTEGER,
    target_zy INTEGER,
    target_xtile INTEGER,
    target_ytile INTEGER,
    target_south REAL,
    target_north REAL,
    target_west REAL,
    target_east REAL,
    target_bst_xy TEXT,
    status TEXT DEFAULT 'open',
    note TEXT,
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS order_items (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id TEXT NOT NULL,
    item_code TEXT NOT NULL,
    requested_qty INTEGER NOT NULL DEFAULT 0,
    accepted_qty INTEGER NOT NULL DEFAULT 0,
    fulfilled_qty INTEGER NOT NULL DEFAULT 0,
    remaining_qty INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY(order_id) REFERENCES orders(order_id),
    FOREIGN KEY(item_code) REFERENCES item_master(item_code)
);

CREATE TABLE IF NOT EXISTS offers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    offer_id TEXT UNIQUE NOT NULL,
    order_id TEXT NOT NULL,
    responder_node TEXT,
    status TEXT DEFAULT 'offered',
    note TEXT,
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL,
    FOREIGN KEY(order_id) REFERENCES orders(order_id)
);

CREATE TABLE IF NOT EXISTS offer_items (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    offer_id TEXT NOT NULL,
    item_code TEXT NOT NULL,
    offered_qty INTEGER NOT NULL DEFAULT 0,
    accepted_qty INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY(offer_id) REFERENCES offers(offer_id),
    FOREIGN KEY(item_code) REFERENCES item_master(item_code)
);

CREATE TABLE IF NOT EXISTS business_events (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    event_type TEXT NOT NULL,
    order_id TEXT,
    offer_id TEXT,
    payload_json TEXT,
    created_at TEXT NOT NULL
);
