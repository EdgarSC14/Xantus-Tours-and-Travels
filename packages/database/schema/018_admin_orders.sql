PRAGMA foreign_keys = ON;

ALTER TABLE excursion_orders ADD COLUMN slot_date TEXT;
ALTER TABLE excursion_orders ADD COLUMN admin_notes TEXT;
ALTER TABLE excursion_orders ADD COLUMN cancelled_at TEXT;
ALTER TABLE excursion_orders ADD COLUMN cancellation_reason TEXT;

CREATE INDEX IF NOT EXISTS idx_excursion_orders_slot_date ON excursion_orders(slot_date);
CREATE INDEX IF NOT EXISTS idx_excursion_date_slots_upcoming ON excursion_date_slots(slot_date, excursion_id);
