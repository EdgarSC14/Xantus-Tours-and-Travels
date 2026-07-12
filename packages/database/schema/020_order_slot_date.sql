PRAGMA foreign_keys = ON;

ALTER TABLE excursion_orders ADD COLUMN slot_date TEXT;

CREATE INDEX IF NOT EXISTS idx_excursion_orders_excursion_slot ON excursion_orders(excursion_id, slot_date, status);
