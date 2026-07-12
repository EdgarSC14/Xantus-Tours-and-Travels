ALTER TABLE excursions ADD COLUMN provider_user_id TEXT REFERENCES users(id);

CREATE TABLE IF NOT EXISTS excursion_date_slots (
  id TEXT PRIMARY KEY,
  excursion_id INTEGER NOT NULL REFERENCES excursions(id) ON DELETE CASCADE,
  slot_date TEXT NOT NULL,
  available_places INTEGER NOT NULL CHECK (available_places > 0),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (excursion_id, slot_date)
);

CREATE INDEX IF NOT EXISTS idx_excursions_provider_user ON excursions(provider_user_id);
CREATE INDEX IF NOT EXISTS idx_excursion_slots_date ON excursion_date_slots(slot_date, excursion_id);
