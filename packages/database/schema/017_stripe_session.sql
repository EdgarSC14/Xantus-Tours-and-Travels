PRAGMA foreign_keys = ON;

ALTER TABLE excursion_orders ADD COLUMN stripe_session_id TEXT;

CREATE INDEX IF NOT EXISTS idx_excursion_orders_stripe_session ON excursion_orders(stripe_session_id);
