CREATE TABLE login_links (
  hash TEXT PRIMARY KEY,
  email TEXT NOT NULL,
  goes_to TEXT NOT NULL,
  sent_at INTEGER NOT NULL,
  until INTEGER NOT NULL,
  used_at INTEGER
);
CREATE INDEX login_links_sent ON login_links (sent_at);
