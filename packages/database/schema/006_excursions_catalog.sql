PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS states (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  key TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL UNIQUE,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS destinations (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  state_id INTEGER NOT NULL REFERENCES states(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  latitude REAL,
  longitude REAL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS excursions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  state_id INTEGER NOT NULL REFERENCES states(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  tour_type TEXT,
  difficulty TEXT,
  adult_price DECIMAL(10,2),
  child_price DECIMAL(10,2),
  departure_time TEXT,
  meeting_point TEXT,
  duration_hours INTEGER,
  min_people INTEGER DEFAULT 1,
  max_people INTEGER,
  image TEXT,
  slug TEXT UNIQUE,
  featured INTEGER DEFAULT 0,
  status TEXT DEFAULT 'Activo',
  notes TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS excursion_destinations (
  excursion_id INTEGER NOT NULL REFERENCES excursions(id) ON DELETE CASCADE,
  destination_id INTEGER NOT NULL REFERENCES destinations(id) ON DELETE CASCADE,
  visit_order INTEGER DEFAULT 1,
  PRIMARY KEY (excursion_id, destination_id)
);

-- Existing app already has an activities table. This avoids schema collision.
CREATE TABLE IF NOT EXISTS excursion_activity_types (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL UNIQUE,
  description TEXT,
  icon TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS excursion_activities (
  excursion_id INTEGER NOT NULL REFERENCES excursions(id) ON DELETE CASCADE,
  activity_id INTEGER NOT NULL REFERENCES excursion_activity_types(id) ON DELETE CASCADE,
  activity_order INTEGER DEFAULT 1,
  PRIMARY KEY (excursion_id, activity_id)
);

CREATE TABLE IF NOT EXISTS includes_items (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  excursion_id INTEGER NOT NULL REFERENCES excursions(id) ON DELETE CASCADE,
  item TEXT NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS extra_costs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  excursion_id INTEGER NOT NULL REFERENCES excursions(id) ON DELETE CASCADE,
  concept TEXT NOT NULL,
  adult_price DECIMAL(10,2),
  child_price DECIMAL(10,2),
  required INTEGER DEFAULT 0,
  notes TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE activities ADD COLUMN state_id INTEGER REFERENCES states(id);

CREATE INDEX IF NOT EXISTS idx_states_name ON states(name);
CREATE INDEX IF NOT EXISTS idx_states_key ON states(key);
CREATE INDEX IF NOT EXISTS idx_destinations_state ON destinations(state_id);
CREATE INDEX IF NOT EXISTS idx_destinations_name ON destinations(name);
CREATE INDEX IF NOT EXISTS idx_excursions_state ON excursions(state_id);
CREATE INDEX IF NOT EXISTS idx_excursions_name ON excursions(name);
CREATE INDEX IF NOT EXISTS idx_excursions_price ON excursions(adult_price);
CREATE INDEX IF NOT EXISTS idx_excursions_status ON excursions(status);
CREATE INDEX IF NOT EXISTS idx_excursion_destinations ON excursion_destinations(excursion_id);
CREATE INDEX IF NOT EXISTS idx_excursion_activities ON excursion_activities(excursion_id);
CREATE INDEX IF NOT EXISTS idx_extra_costs ON extra_costs(excursion_id);
CREATE INDEX IF NOT EXISTS idx_includes_items ON includes_items(excursion_id);
CREATE INDEX IF NOT EXISTS idx_activities_state_id ON activities(state_id);

INSERT INTO states (key, name) VALUES
  ('ciudad-de-mexico', 'Ciudad de Mexico'),
  ('estado-de-mexico', 'Estado de Mexico'),
  ('guerrero', 'Guerrero'),
  ('guanajuato', 'Guanajuato'),
  ('hidalgo', 'Hidalgo'),
  ('michoacan', 'Michoacan'),
  ('morelos', 'Morelos'),
  ('puebla', 'Puebla'),
  ('queretaro', 'Queretaro'),
  ('tlaxcala', 'Tlaxcala'),
  ('veracruz', 'Veracruz')
ON CONFLICT(key) DO UPDATE SET
  name = excluded.name,
  updated_at = CURRENT_TIMESTAMP;

WITH v(state_key, name, description, latitude, longitude) AS (
  VALUES
    ('ciudad-de-mexico', 'Centro Historico', 'Arquitectura, gastronomia y cultura urbana.', 19.4326, -99.1332),
    ('estado-de-mexico', 'Toluca', 'Cosmovitral, portales y centro historico.', 19.2925, -99.6569),
    ('guerrero', 'Taxco', 'Plata, callejones y arquitectura colonial.', 18.5565, -99.6051),
    ('guanajuato', 'Guanajuato capital', 'Callejones, tuneles y plazas historicas.', 21.0190, -101.2574),
    ('hidalgo', 'Huasca de Ocampo', 'Prismas basalticos y paisaje natural.', 20.2034, -98.5766),
    ('michoacan', 'Morelia', 'Cantera rosa, catedral y dulces tradicionales.', 19.7027, -101.1924),
    ('morelos', 'Tepoztlan', 'Mercado, senderos y barrio magico.', 18.9848, -99.0931),
    ('puebla', 'Puebla centro', 'Mole, talavera y barroco poblano.', 19.0414, -98.2063),
    ('queretaro', 'Queretaro centro', 'Acueducto, plazas y casonas.', 20.5888, -100.3899),
    ('tlaxcala', 'Tlaxcala centro', 'Murales, plazas y pan de fiesta.', 19.3182, -98.2375),
    ('veracruz', 'Veracruz puerto', 'Malecon, cafe y son jarocho.', 19.1738, -96.1342)
)
INSERT INTO destinations (state_id, name, description, latitude, longitude)
SELECT s.id, v.name, v.description, v.latitude, v.longitude
FROM v
JOIN states s ON s.key = v.state_key
WHERE NOT EXISTS (
  SELECT 1 FROM destinations d WHERE d.state_id = s.id AND d.name = v.name
);

WITH v(state_key, name, description, tour_type, difficulty, adult_price, child_price, departure_time, meeting_point, duration_hours, min_people, max_people, image, slug, featured, notes) AS (
  VALUES
    ('ciudad-de-mexico', 'Centro Historico y tacos', 'Ruta cultural y gastronomica por el centro.', 'Cultural', 'Facil', 780, 620, '10:00', 'Alameda Central', 4, 1, 14, 'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=1200&q=80', 'centro-historico-tacos', 1, 'Incluye guia local.'),
    ('estado-de-mexico', 'Cosmovitral y Toluca centro', 'Vitral monumental, jardin botanico y portales.', 'Cultural', 'Facil', 640, 520, '10:00', 'Entrada del Cosmovitral', 3, 1, 12, 'https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80', 'cosmovitral-toluca-centro', 1, 'Actividad mixta.'),
    ('guerrero', 'Taxco plata y callejones', 'Talleres de plata, Santa Prisca y miradores.', 'Cultural', 'Media', 880, 700, '09:00', 'Santa Prisca', 4, 1, 10, 'https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80', 'taxco-plata-callejones-excursion', 1, 'Calles con pendiente.'),
    ('guanajuato', 'Callejoneada historica', 'Leyendas, plazas y tuneles de Guanajuato.', 'Cultural', 'Facil', 760, 610, '18:00', 'Teatro Juarez', 3, 1, 16, 'https://images.unsplash.com/photo-1518105779142-d975f22f1b0a?auto=format&fit=crop&w=1200&q=80', 'callejoneada-historica-guanajuato', 1, 'Salida vespertina.'),
    ('hidalgo', 'Prismas Basalticos', 'Cascadas, columnas basalticas y haciendas.', 'Naturaleza', 'Facil', 720, 580, '08:30', 'Entrada Prismas Basalticos', 4, 1, 14, 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80', 'prismas-basalticos-excursion', 1, 'Recomendable calzado comodo.'),
    ('michoacan', 'Morelia cantera rosa', 'Centro historico, catedral y dulces.', 'Cultural', 'Facil', 690, 550, '10:00', 'Catedral de Morelia', 3, 1, 12, 'https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80', 'morelia-cantera-rosa-excursion', 1, 'Actividad mixta.'),
    ('morelos', 'Tepoztlan mercado y sendero', 'Mercado local y caminata ligera.', 'Aventura', 'Media', 680, 540, '08:00', 'Exconvento de Tepoztlan', 4, 1, 10, 'https://images.unsplash.com/photo-1445307806294-bff7f67ff225?auto=format&fit=crop&w=1200&q=80', 'tepoztlan-mercado-sendero-excursion', 1, 'Sujeto a clima.'),
    ('puebla', 'Sabores de Puebla barroca', 'Mole, talavera y centro historico.', 'Gastronomia', 'Facil', 820, 650, '11:00', 'Zocalo de Puebla', 4, 1, 12, 'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=1200&q=80', 'sabores-puebla-barroca-excursion', 1, 'Degustaciones incluidas.'),
    ('queretaro', 'Acueducto y casonas', 'Mirador de los Arcos, plazas y casonas.', 'Cultural', 'Facil', 650, 520, '10:00', 'Mirador de los Arcos', 3, 1, 14, 'https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80', 'queretaro-acueducto-casonas-excursion', 1, 'Actividad mixta.'),
    ('tlaxcala', 'Murales y plazas de Tlaxcala', 'Murales, centro historico y pan local.', 'Arte', 'Facil', 560, 450, '10:00', 'Palacio de Gobierno', 3, 1, 12, 'https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80', 'murales-plazas-tlaxcala-excursion', 1, 'Recorrido compacto.'),
    ('veracruz', 'Malecon y cafe veracruzano', 'Puerto, cafe lechero y centro historico.', 'Cultural', 'Facil', 690, 550, '17:00', 'Faro Venustiano Carranza', 3, 1, 14, 'https://images.unsplash.com/photo-1519501025264-65ba15a82390?auto=format&fit=crop&w=1200&q=80', 'malecon-cafe-veracruzano', 1, 'Revisar viento costero.')
)
INSERT INTO excursions (
  state_id, name, description, tour_type, difficulty, adult_price, child_price,
  departure_time, meeting_point, duration_hours, min_people, max_people, image,
  slug, featured, status, notes
)
SELECT s.id, v.name, v.description, v.tour_type, v.difficulty, v.adult_price, v.child_price,
  v.departure_time, v.meeting_point, v.duration_hours, v.min_people, v.max_people, v.image,
  v.slug, v.featured, 'Activo', v.notes
FROM v
JOIN states s ON s.key = v.state_key
ON CONFLICT(slug) DO UPDATE SET
  state_id = excluded.state_id,
  name = excluded.name,
  description = excluded.description,
  tour_type = excluded.tour_type,
  difficulty = excluded.difficulty,
  adult_price = excluded.adult_price,
  child_price = excluded.child_price,
  departure_time = excluded.departure_time,
  meeting_point = excluded.meeting_point,
  duration_hours = excluded.duration_hours,
  min_people = excluded.min_people,
  max_people = excluded.max_people,
  image = excluded.image,
  featured = excluded.featured,
  status = excluded.status,
  notes = excluded.notes,
  updated_at = CURRENT_TIMESTAMP;

INSERT INTO excursion_activity_types (name, description, icon) VALUES
  ('Caminata guiada', 'Recorrido a pie con guia local.', 'footprints'),
  ('Degustacion', 'Prueba de comida o bebida local.', 'utensils'),
  ('Fotografia', 'Paradas para fotos y miradores.', 'camera'),
  ('Historia local', 'Contexto historico y cultural.', 'landmark'),
  ('Naturaleza', 'Paisaje, sendero o area natural.', 'leaf')
ON CONFLICT(name) DO UPDATE SET
  description = excluded.description,
  icon = excluded.icon;

INSERT INTO excursion_activities (excursion_id, activity_id, activity_order)
SELECT e.id, a.id, 1
FROM excursions e
JOIN excursion_activity_types a ON a.name = 'Historia local'
WHERE NOT EXISTS (
  SELECT 1 FROM excursion_activities ea WHERE ea.excursion_id = e.id AND ea.activity_id = a.id
);

INSERT INTO includes_items (excursion_id, item)
SELECT e.id, 'Guia local'
FROM excursions e
WHERE NOT EXISTS (
  SELECT 1 FROM includes_items i WHERE i.excursion_id = e.id AND i.item = 'Guia local'
);

INSERT INTO extra_costs (excursion_id, concept, adult_price, child_price, required, notes)
SELECT e.id, 'Alimentos no especificados', NULL, NULL, 0, 'Solo aplica si el viajero consume por cuenta propia.'
FROM excursions e
WHERE NOT EXISTS (
  SELECT 1 FROM extra_costs c WHERE c.excursion_id = e.id AND c.concept = 'Alimentos no especificados'
);

UPDATE activities
SET state_id = (SELECT id FROM states WHERE states.key = activities.state)
WHERE state_id IS NULL;
