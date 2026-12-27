CREATE TABLE versions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  project TEXT NOT NULL,
  version TEXT NOT NULL,
  live_at TEXT NOT NULL
);
CREATE INDEX versions_by_project ON versions (project, id);
INSERT INTO versions (project, version, live_at)
  SELECT t.project, c.site_version, MIN(c.created_at) FROM comments c JOIN threads t ON t.id = c.thread_id GROUP BY t.project, c.site_version ORDER BY 3;
ALTER TABLE comments ADD COLUMN version_id INTEGER REFERENCES versions(id);
UPDATE comments SET version_id = (SELECT v.id FROM versions v JOIN threads t ON t.project = v.project WHERE t.id = comments.thread_id AND v.version = comments.site_version);
CREATE TABLE captures (
  id TEXT PRIMARY KEY,
  version_id INTEGER NOT NULL REFERENCES versions(id),
  page TEXT NOT NULL,
  width INTEGER NOT NULL,
  status TEXT NOT NULL,
  height INTEGER NOT NULL DEFAULT 0,
  attempts INTEGER NOT NULL DEFAULT 0,
  created_at TEXT NOT NULL,
  UNIQUE (version_id, page, width)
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
