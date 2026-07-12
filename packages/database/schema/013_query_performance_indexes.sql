CREATE INDEX IF NOT EXISTS idx_excursion_orders_status_excursion
ON excursion_orders(status, excursion_id);

CREATE INDEX IF NOT EXISTS idx_excursions_status_state_people
ON excursions(status, state_id, max_people);

CREATE INDEX IF NOT EXISTS idx_locations_active_order
ON locations(active, display_order);
