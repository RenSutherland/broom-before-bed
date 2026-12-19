CREATE TABLE IF NOT EXISTS bbb_public_playtest_lists_v1 (
  id TEXT PRIMARY KEY,
  guest_hash TEXT NOT NULL,
  owner_hash TEXT NOT NULL,
  title TEXT NOT NULL,
  items TEXT NOT NULL,
  revision INTEGER NOT NULL DEFAULT 1,
  expires INTEGER NOT NULL,
  race TEXT
);
CREATE INDEX IF NOT EXISTS bbb_public_playtest_expiry_v1 ON bbb_public_playtest_lists_v1(expires);
