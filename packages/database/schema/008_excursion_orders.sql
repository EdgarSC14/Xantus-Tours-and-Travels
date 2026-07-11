PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS excursion_orders (
  id TEXT PRIMARY KEY,
  order_code TEXT NOT NULL UNIQUE,
  tourist_id TEXT NOT NULL REFERENCES users(id),
  excursion_id INTEGER NOT NULL REFERENCES excursions(id),
  number_of_people INTEGER NOT NULL CHECK (number_of_people > 0),
  unit_price INTEGER NOT NULL,
  subtotal INTEGER NOT NULL,
  platform_fee INTEGER NOT NULL,
  total INTEGER NOT NULL,
  currency TEXT NOT NULL DEFAULT 'MXN',
  payment_method TEXT NOT NULL CHECK (payment_method IN ('CARD', 'CRYPTO')),
  status TEXT NOT NULL DEFAULT 'PENDING_PAYMENT',
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_excursion_orders_tourist_status ON excursion_orders(tourist_id, status);
CREATE INDEX IF NOT EXISTS idx_excursion_orders_excursion ON excursion_orders(excursion_id);
