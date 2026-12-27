CREATE TABLE people (
  email TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  first_seen TEXT NOT NULL,
  last_seen TEXT NOT NULL,
  hint_seen_at TEXT
);
CREATE TABLE threads (
  id TEXT PRIMARY KEY,
  project TEXT NOT NULL,
  num INTEGER NOT NULL,
  page TEXT NOT NULL,
  page_title TEXT NOT NULL,
  anchor TEXT NOT NULL,
  created_by TEXT NOT NULL REFERENCES people(email),
  created_at TEXT NOT NULL,
  last_comment_at TEXT NOT NULL,
  resolved_at TEXT,
  resolved_by TEXT REFERENCES people(email),
  UNIQUE (project, num)
);
CREATE TABLE comments (
  id TEXT PRIMARY KEY,
  thread_id TEXT NOT NULL REFERENCES threads(id) ON DELETE CASCADE,
  author TEXT NOT NULL REFERENCES people(email),
  body TEXT NOT NULL,
  mentions TEXT NOT NULL DEFAULT '[]',
  cc TEXT NOT NULL DEFAULT '[]',
  site_version TEXT NOT NULL,
  created_at TEXT NOT NULL,
  edited_at TEXT,
  deleted_at TEXT
);
CREATE INDEX comments_by_thread ON comments (thread_id, created_at);
