ALTER TABLE people ADD COLUMN lang TEXT NOT NULL DEFAULT 'en';
ALTER TABLE people ADD COLUMN slack_id TEXT;
ALTER TABLE people ADD COLUMN slack_checked_at TEXT;
CREATE TABLE notices (
  comment_id TEXT NOT NULL REFERENCES comments(id) ON DELETE CASCADE,
  email TEXT NOT NULL REFERENCES people(email),
  channel TEXT NOT NULL,
  reason TEXT NOT NULL,
  state TEXT NOT NULL DEFAULT 'waiting',
  due_at TEXT NOT NULL,
  tries INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (comment_id, email, channel)
);
CREATE INDEX notices_waiting ON notices (state, due_at);
CREATE TABLE mutes (
  email TEXT NOT NULL REFERENCES people(email),
  project TEXT NOT NULL,
  thread_id TEXT NOT NULL DEFAULT '',
  PRIMARY KEY (email, project, thread_id)
);
