PRAGMA foreign_keys = ON;

ALTER TABLE excursion_orders ADD COLUMN reschedule_requested_date TEXT;
ALTER TABLE excursion_orders ADD COLUMN reschedule_request_reason TEXT;
