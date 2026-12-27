CREATE TABLE reads (
  email TEXT NOT NULL REFERENCES people(email),
  comment_id TEXT NOT NULL REFERENCES comments(id) ON DELETE CASCADE,
  unread INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (email, comment_id)
);
CREATE INDEX reads_comment ON reads (comment_id);
CREATE TABLE visits (
  email TEXT NOT NULL REFERENCES people(email),
  project TEXT NOT NULL,
  since TEXT NOT NULL,
  PRIMARY KEY (email, project)
);
ALTER TABLE comments ADD COLUMN skip TEXT NOT NULL DEFAULT '[]';
