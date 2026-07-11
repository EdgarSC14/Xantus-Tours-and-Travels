PRAGMA foreign_keys = ON;

ALTER TABLE excursion_orders ADD COLUMN payment_tx_hash TEXT;
ALTER TABLE excursion_orders ADD COLUMN wallet_address TEXT;
ALTER TABLE excursion_orders ADD COLUMN crypto_amount TEXT;
ALTER TABLE excursion_orders ADD COLUMN crypto_currency TEXT;
ALTER TABLE excursion_orders ADD COLUMN chain_id INTEGER;

CREATE INDEX IF NOT EXISTS idx_excursion_orders_tx ON excursion_orders(payment_tx_hash);
