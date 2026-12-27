CREATE TABLE mail_account (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  address TEXT NOT NULL,
  name TEXT NOT NULL,
  sealed TEXT NOT NULL,
  connected_at TEXT NOT NULL,
  ended_at TEXT,
  problem TEXT
);
CREATE TABLE settings (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL
);
ALTER TABLE people ADD COLUMN email_off_at TEXT;
