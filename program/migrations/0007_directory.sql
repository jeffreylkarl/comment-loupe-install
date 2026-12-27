CREATE TABLE directory (
  email TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  slack_id TEXT NOT NULL,
  lang TEXT NOT NULL,
  search TEXT NOT NULL,
  run TEXT NOT NULL
);
