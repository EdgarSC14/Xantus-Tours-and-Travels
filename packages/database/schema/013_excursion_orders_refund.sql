PRAGMA foreign_keys = ON;

ALTER TABLE excursion_orders ADD COLUMN refund_tx_hash TEXT;
