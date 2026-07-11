PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS locations (
  key TEXT PRIMARY KEY,
  label TEXT NOT NULL,
  latitude REAL NOT NULL,
  longitude REAL NOT NULL,
  display_order INTEGER NOT NULL DEFAULT 0,
  active INTEGER NOT NULL DEFAULT 1,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO locations (key, label, latitude, longitude, display_order, active) VALUES
  ('ciudad-de-mexico', 'Ciudad de Mexico', 19.4326, -99.1332, 1, 1),
  ('estado-de-mexico', 'Estado de Mexico', 19.2925, -99.6569, 2, 1),
  ('guerrero', 'Guerrero', 17.5515, -99.5006, 3, 1),
  ('guanajuato', 'Guanajuato', 21.0190, -101.2574, 4, 1),
  ('hidalgo', 'Hidalgo', 20.1011, -98.7591, 5, 1),
  ('michoacan', 'Michoacan', 19.7027, -101.1924, 6, 1),
  ('morelos', 'Morelos', 18.9242, -99.2216, 7, 1),
  ('puebla', 'Puebla', 19.0414, -98.2063, 8, 1),
  ('queretaro', 'Queretaro', 20.5888, -100.3899, 9, 1),
  ('tlaxcala', 'Tlaxcala', 19.3182, -98.2375, 10, 1),
  ('veracruz', 'Veracruz', 19.1738, -96.1342, 11, 1)
ON CONFLICT(key) DO UPDATE SET
  label = excluded.label,
  latitude = excluded.latitude,
  longitude = excluded.longitude,
  display_order = excluded.display_order,
  active = excluded.active,
  updated_at = CURRENT_TIMESTAMP;
