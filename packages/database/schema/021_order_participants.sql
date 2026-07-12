PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS order_participants (
  id TEXT PRIMARY KEY,
  order_id TEXT NOT NULL REFERENCES excursion_orders(id) ON DELETE CASCADE,
  participant_index INTEGER NOT NULL,
  full_name TEXT NOT NULL,
  age INTEGER NOT NULL CHECK (age > 0 AND age <= 120),
  medical_conditions TEXT,
  physical_condition TEXT,
  review_status TEXT NOT NULL DEFAULT 'PENDING',
  rejection_reason TEXT,
  reviewed_at TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE (order_id, participant_index)
);

CREATE INDEX IF NOT EXISTS idx_order_participants_order ON order_participants(order_id, review_status);

ALTER TABLE excursion_orders ADD COLUMN approved_participants INTEGER;
ALTER TABLE excursion_orders ADD COLUMN refund_amount_mxn INTEGER;
