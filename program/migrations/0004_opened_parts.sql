DROP TABLE thread_states;
DROP TABLE captures;
CREATE TABLE captures (
  id TEXT PRIMARY KEY,
  version_id INTEGER NOT NULL REFERENCES versions(id),
  page TEXT NOT NULL,
  width INTEGER NOT NULL,
  view TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL,
  height INTEGER NOT NULL DEFAULT 0,
  attempts INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL,
  UNIQUE (version_id, page, width, view)
);
CREATE TABLE thread_states (
  thread_id TEXT NOT NULL REFERENCES threads(id) ON DELETE CASCADE,
  version_id INTEGER NOT NULL REFERENCES versions(id),
  capture_id TEXT NOT NULL REFERENCES captures(id),
  found INTEGER NOT NULL,
  x REAL NOT NULL, y REAL NOT NULL, w REAL NOT NULL, h REAL NOT NULL,
  words TEXT NOT NULL,
  changed INTEGER NOT NULL,
  PRIMARY KEY (thread_id, version_id)
);
