-- Patient accounts and authenticated review ownership
CREATE TABLE IF NOT EXISTS user_sessions (
  id TEXT PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  token_hash TEXT NOT NULL UNIQUE,
  expires_at TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_user_sessions_user_expiry ON user_sessions(user_id, expires_at);
CREATE INDEX IF NOT EXISTS idx_reviews_user_doctor ON reviews(user_id, doctor_id) WHERE user_id IS NOT NULL AND doctor_id IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_reviews_user_hospital ON reviews(user_id, hospital_id) WHERE user_id IS NOT NULL AND hospital_id IS NOT NULL;
