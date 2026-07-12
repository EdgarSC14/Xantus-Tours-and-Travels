-- Micropagos: propinas on-chain al guía/proveedor.
-- Wallet donde el proveedor recibe sus propinas (100% directas).
ALTER TABLE users ADD COLUMN wallet_address TEXT;

CREATE TABLE IF NOT EXISTS provider_tips (
  id TEXT PRIMARY KEY,
  order_id TEXT REFERENCES excursion_orders(id) ON DELETE SET NULL,
  excursion_id INTEGER REFERENCES excursions(id) ON DELETE SET NULL,
  tourist_id TEXT NOT NULL REFERENCES users(id),
  provider_user_id TEXT REFERENCES users(id),
  provider_wallet TEXT NOT NULL,
  from_wallet TEXT NOT NULL,
  amount_mxn INTEGER NOT NULL,
  crypto_amount TEXT NOT NULL,
  crypto_currency TEXT NOT NULL DEFAULT 'ETH',
  chain_id INTEGER NOT NULL,
  tx_hash TEXT NOT NULL UNIQUE,
  message TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_provider_tips_provider ON provider_tips(provider_user_id);
CREATE INDEX IF NOT EXISTS idx_provider_tips_order ON provider_tips(order_id);
CREATE INDEX IF NOT EXISTS idx_provider_tips_tourist ON provider_tips(tourist_id);
