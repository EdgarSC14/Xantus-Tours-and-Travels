PRAGMA foreign_keys = ON;

INSERT INTO users (id, name, last_name, email, password_hash, phone, role, status)
VALUES ('usr_xantus_seed_provider', 'Xantus', 'Tours', 'provider@xantus.local', 'seed-only', '+525500000000', 'PROVIDER', 'ACTIVE')
ON CONFLICT(id) DO UPDATE SET
  name = excluded.name,
  last_name = excluded.last_name,
  email = excluded.email,
  phone = excluded.phone,
  updated_at = CURRENT_TIMESTAMP;

INSERT INTO provider_profiles (id, user_id, business_name, description, contact_email, contact_phone, verification_status, verified_at)
VALUES (
  'prov_xantus_seed',
  'usr_xantus_seed_provider',
  'Xantus Tours and Travels',
  'Experiencias curadas en Ciudad de México.',
  'provider@xantus.local',
  '+525500000000',
  'VERIFIED',
  CURRENT_TIMESTAMP
)
ON CONFLICT(id) DO UPDATE SET
  business_name = excluded.business_name,
  description = excluded.description,
  contact_email = excluded.contact_email,
  contact_phone = excluded.contact_phone,
  verification_status = excluded.verification_status,
  updated_at = CURRENT_TIMESTAMP;

INSERT INTO categories (id, name, slug, description, icon) VALUES
  ('cat_historia', 'Historia', 'historia', 'Museos y patrimonio cultural.', 'landmark'),
  ('cat_bicicleta', 'Tours en bicicleta', 'tours-en-bicicleta', 'Rutas urbanas en bici.', 'bike'),
  ('cat_gastronomia', 'Gastronomía', 'gastronomia', 'Comida local y mercados.', 'utensils'),
  ('cat_naturaleza', 'Naturaleza', 'naturaleza', 'Canales, parques y áreas verdes.', 'leaf'),
  ('cat_cultura_popular', 'Cultura popular', 'cultura-popular', 'Espectáculos y tradiciones urbanas.', 'ticket'),
  ('cat_arte', 'Arte', 'arte', 'Museos, casas y barrios artísticos.', 'palette'),
  ('cat_aventura', 'Aventura', 'aventura', 'Actividad física al aire libre.', 'mountain'),
  ('cat_diseno', 'Diseño', 'diseno', 'Galerías, tiendas y cafés de autor.', 'sparkles')
ON CONFLICT(id) DO UPDATE SET
  name = excluded.name,
  slug = excluded.slug,
  description = excluded.description,
  icon = excluded.icon,
  updated_at = CURRENT_TIMESTAMP;

INSERT INTO activities (
  id, provider_id, category_id, name, slug, short_description, description, address, borough, latitude, longitude,
  meeting_point, price_per_person, duration_minutes, minimum_age, maximum_capacity, environment, difficulty_level,
  status, average_rating, cancellation_policy
) VALUES
  ('act_museo_antropologia', 'prov_xantus_seed', 'cat_historia', 'Museo Nacional de Antropología con guía', 'museo-nacional-antropologia', 'Recorrido curado por salas mexicas, mayas y culturas del Golfo.', 'Recorrido guiado por piezas clave del museo, con contexto histórico y tiempo para preguntas.', 'Av. Paseo de la Reforma s/n, Polanco', 'Miguel Hidalgo', 19.4260, -99.1863, 'Entrada principal del museo', 690, 150, 8, 12, 'INDOOR', 'EASY', 'PUBLISHED', 4.9, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_bici_chapultepec', 'prov_xantus_seed', 'cat_bicicleta', 'Paseo en bicicleta por Chapultepec', 'bicicleta-chapultepec', 'Ruta arbolada por el bosque, lagos y avenidas históricas.', 'Paseo relajado en bici por puntos clásicos del bosque con pausas para fotos.', 'Bosque de Chapultepec I Sección', 'Miguel Hidalgo', 19.4204, -99.1819, 'Puerta de Leones', 520, 120, 12, 10, 'OUTDOOR', 'EASY', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_tacos_centro', 'prov_xantus_seed', 'cat_gastronomia', 'Ruta de tacos del Centro Histórico', 'ruta-tacos-centro-historico', 'Cinco paradas bajo portales, mercados y taquerías de barrio.', 'Caminata gastronómica con tacos, salsas y relatos del Centro Histórico.', 'Centro Histórico', 'Cuauhtémoc', 19.4326, -99.1332, 'Kiosco de Alameda Central', 780, 180, 10, 14, 'MIXED', 'EASY', 'PUBLISHED', 4.8, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_xochimilco', 'prov_xantus_seed', 'cat_naturaleza', 'Amanecer en trajinera por Xochimilco', 'amanecer-xochimilco', 'Canales tranquilos, chinampas activas y desayuno local.', 'Salida temprana en trajinera para ver canales, chinampas y aves antes de la hora pico.', 'Embarcadero Cuemanco', 'Xochimilco', 19.2847, -99.0997, 'Acceso principal de Cuemanco', 920, 210, 6, 16, 'OUTDOOR', 'EASY', 'PUBLISHED', 4.9, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_lucha_libre', 'prov_xantus_seed', 'cat_cultura_popular', 'Noche de lucha libre y antojitos', 'noche-lucha-libre', 'Arena clásica, máscaras, taquería cercana y guía local.', 'Noche de lucha libre con introducción al ritual, boletos y parada para antojitos.', 'Arena México, Dr. Lavista 189', 'Cuauhtémoc', 19.4241, -99.1539, 'Taquilla principal de Arena México', 860, 210, 12, 12, 'INDOOR', 'EASY', 'PUBLISHED', 4.8, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_coyoacan_frida', 'prov_xantus_seed', 'cat_arte', 'Coyoacán, Frida y mercado local', 'coyoacan-frida-mercado', 'Calles coloniales, museo, tostadas de mercado y café de barrio.', 'Recorrido por Coyoacán con historia local, arte, mercado y pausa de café.', 'Centro de Coyoacán', 'Coyoacán', 19.3498, -99.1626, 'Fuente de los Coyotes', 980, 240, 8, 10, 'MIXED', 'EASY', 'PUBLISHED', 4.9, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_ajusco_senderismo', 'prov_xantus_seed', 'cat_aventura', 'Senderismo suave en el Ajusco', 'senderismo-ajusco', 'Bosque de altura, miradores y picnic con productos locales.', 'Caminata de bajo ritmo por bosque de pino, con mirador y picnic sencillo.', 'Carretera Picacho-Ajusco', 'Tlalpan', 19.2181, -99.2587, 'Estacionamiento del parque', 740, 300, 12, 8, 'OUTDOOR', 'MEDIUM', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_roma_diseno', 'prov_xantus_seed', 'cat_diseno', 'Diseño, galerías y café en Roma-Condesa', 'diseno-cafe-roma-condesa', 'Galerías independientes, tiendas de autor y cata de café mexicano.', 'Paseo curado por estudios, galerías pequeñas, tiendas de diseño y café de especialidad.', 'Roma Norte', 'Cuauhtémoc', 19.4167, -99.1617, 'Plaza Río de Janeiro', 680, 180, 10, 12, 'MIXED', 'EASY', 'PUBLISHED', 4.6, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_castillo_chapultepec', 'prov_xantus_seed', 'cat_historia', 'Castillo de Chapultepec y miradores', 'castillo-chapultepec-miradores', 'Historia imperial, terrazas panorámicas y bosque cercano.', 'Visita guiada por salones, terrazas y pasajes clave del Castillo de Chapultepec.', 'Bosque de Chapultepec I Sección', 'Miguel Hidalgo', 19.4205, -99.1816, 'Monumento a los Niños Héroes', 760, 180, 8, 12, 'MIXED', 'EASY', 'PUBLISHED', 4.8, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_unam_murales', 'prov_xantus_seed', 'cat_arte', 'Murales y arquitectura de Ciudad Universitaria', 'murales-arquitectura-unam', 'Biblioteca Central, Rectoría, esculturas y lava volcánica.', 'Recorrido por el campus central de la UNAM, patrimonio mundial, murales y espacios abiertos.', 'Ciudad Universitaria', 'Coyoacán', 19.3320, -99.1860, 'Metro Universidad, salida principal', 620, 180, 10, 14, 'OUTDOOR', 'EASY', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_jamaica_flores', 'prov_xantus_seed', 'cat_gastronomia', 'Mercado de Jamaica flores y sabores', 'mercado-jamaica-flores-sabores', 'Pasillos de flores, jugos, antojitos y vida de mercado.', 'Exploración de puestos de flores, comida popular y compras guiadas en Mercado Jamaica.', 'Mercado Jamaica', 'Venustiano Carranza', 19.4087, -99.1228, 'Entrada sobre Congreso de la Unión', 540, 150, 8, 10, 'INDOOR', 'EASY', 'PUBLISHED', 4.6, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_pulque_cantinas', 'prov_xantus_seed', 'cat_cultura_popular', 'Pulquerías históricas y cantinas del Centro', 'pulquerias-cantinas-centro', 'Curados, botanas, historias de barra y música de barrio.', 'Ruta vespertina por pulquerías y cantinas tradicionales con degustaciones moderadas.', 'Centro Histórico', 'Cuauhtémoc', 19.4360, -99.1390, 'Metro Bellas Artes', 840, 210, 18, 10, 'INDOOR', 'EASY', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_milpa_alta_mole', 'prov_xantus_seed', 'cat_gastronomia', 'Cocina de mole en Milpa Alta', 'cocina-mole-milpa-alta', 'Taller familiar, molino, chiles secos y comida completa.', 'Experiencia de cocina tradicional con preparación de mole y comida compartida.', 'San Pedro Atocpan', 'Milpa Alta', 19.2016, -99.0498, 'Parroquia de San Pedro Atocpan', 1250, 300, 10, 8, 'INDOOR', 'EASY', 'PUBLISHED', 4.9, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_cerro_estrella', 'prov_xantus_seed', 'cat_aventura', 'Caminata al Cerro de la Estrella', 'caminata-cerro-estrella', 'Sendero urbano, arqueología local y vista al oriente.', 'Caminata matutina por el parque nacional con paradas históricas y miradores.', 'Cerro de la Estrella', 'Iztapalapa', 19.3447, -99.0928, 'Entrada principal del parque', 520, 180, 12, 10, 'OUTDOOR', 'MEDIUM', 'PUBLISHED', 4.5, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_biblioteca_vasconcelos', 'prov_xantus_seed', 'cat_diseno', 'Biblioteca Vasconcelos y Santa María', 'biblioteca-vasconcelos-santa-maria', 'Arquitectura monumental, jardín botánico y barrio clásico.', 'Visita tranquila por la biblioteca, jardín interior y calles de Santa María la Ribera.', 'Biblioteca Vasconcelos', 'Cuauhtémoc', 19.4479, -99.1517, 'Entrada principal de Biblioteca Vasconcelos', 480, 150, 8, 12, 'INDOOR', 'EASY', 'PUBLISHED', 4.6, 'Cancelación gratis hasta 24 horas antes.'),
  ('act_nocturno_reforma', 'prov_xantus_seed', 'cat_arte', 'Fotografía nocturna en Reforma', 'fotografia-nocturna-reforma', 'Luces urbanas, Ángel, monumentos y técnicas con celular.', 'Caminata nocturna para aprender composición urbana y fotografía de larga exposición sencilla.', 'Paseo de la Reforma', 'Cuauhtémoc', 19.4270, -99.1677, 'Ángel de la Independencia', 590, 150, 12, 10, 'OUTDOOR', 'EASY', 'PUBLISHED', 4.7, 'Cancelación gratis hasta 24 horas antes.')
ON CONFLICT(id) DO UPDATE SET
  category_id = excluded.category_id,
  name = excluded.name,
  slug = excluded.slug,
  short_description = excluded.short_description,
  description = excluded.description,
  address = excluded.address,
  borough = excluded.borough,
  latitude = excluded.latitude,
  longitude = excluded.longitude,
  meeting_point = excluded.meeting_point,
  price_per_person = excluded.price_per_person,
  duration_minutes = excluded.duration_minutes,
  minimum_age = excluded.minimum_age,
  maximum_capacity = excluded.maximum_capacity,
  environment = excluded.environment,
  difficulty_level = excluded.difficulty_level,
  status = excluded.status,
  average_rating = excluded.average_rating,
  cancellation_policy = excluded.cancellation_policy,
  updated_at = CURRENT_TIMESTAMP;

INSERT INTO activity_images (id, activity_id, image_url, alternative_text, display_order, is_cover) VALUES
  ('img_act_museo_antropologia', 'act_museo_antropologia', 'https://images.unsplash.com/photo-1582555172866-f73bb12a2ab3?auto=format&fit=crop&w=1200&q=80', 'Museo Nacional de Antropología', 0, 1),
  ('img_act_bici_chapultepec', 'act_bici_chapultepec', 'https://images.unsplash.com/photo-1541625602330-2277a4c46182?auto=format&fit=crop&w=1200&q=80', 'Bicicleta en parque urbano', 0, 1),
  ('img_act_tacos_centro', 'act_tacos_centro', 'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?auto=format&fit=crop&w=1200&q=80', 'Tacos servidos en mesa', 0, 1),
  ('img_act_xochimilco', 'act_xochimilco', 'https://images.unsplash.com/photo-1596422846543-75c6fc197f07?auto=format&fit=crop&w=1200&q=80', 'Canales de Xochimilco', 0, 1),
  ('img_act_lucha_libre', 'act_lucha_libre', 'https://images.unsplash.com/photo-1577223625816-7546f13df25d?auto=format&fit=crop&w=1200&q=80', 'Arena de espectáculo nocturno', 0, 1),
  ('img_act_coyoacan_frida', 'act_coyoacan_frida', 'https://images.unsplash.com/photo-1518105779142-d975f22f1b0a?auto=format&fit=crop&w=1200&q=80', 'Calle colorida en barrio artístico', 0, 1),
  ('img_act_ajusco_senderismo', 'act_ajusco_senderismo', 'https://images.unsplash.com/photo-1445307806294-bff7f67ff225?auto=format&fit=crop&w=1200&q=80', 'Sendero de bosque', 0, 1),
  ('img_act_roma_diseno', 'act_roma_diseno', 'https://images.unsplash.com/photo-1511920170033-f8396924c348?auto=format&fit=crop&w=1200&q=80', 'Café de especialidad', 0, 1),
  ('img_act_castillo_chapultepec', 'act_castillo_chapultepec', 'https://images.unsplash.com/photo-1518005020951-eccb494ad742?auto=format&fit=crop&w=1200&q=80', 'Arquitectura histórica con mirador', 0, 1),
  ('img_act_unam_murales', 'act_unam_murales', 'https://images.unsplash.com/photo-1511818966892-d7d671e672a2?auto=format&fit=crop&w=1200&q=80', 'Murales y arquitectura moderna', 0, 1),
  ('img_act_jamaica_flores', 'act_jamaica_flores', 'https://images.unsplash.com/photo-1490750967868-88aa4486c946?auto=format&fit=crop&w=1200&q=80', 'Flores de mercado', 0, 1),
  ('img_act_pulque_cantinas', 'act_pulque_cantinas', 'https://images.unsplash.com/photo-1514933651103-005eec06c04b?auto=format&fit=crop&w=1200&q=80', 'Cantina tradicional', 0, 1),
  ('img_act_milpa_alta_mole', 'act_milpa_alta_mole', 'https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=1200&q=80', 'Cocina tradicional', 0, 1),
  ('img_act_cerro_estrella', 'act_cerro_estrella', 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80', 'Sendero con vista urbana', 0, 1),
  ('img_act_biblioteca_vasconcelos', 'act_biblioteca_vasconcelos', 'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=1200&q=80', 'Biblioteca moderna', 0, 1),
  ('img_act_nocturno_reforma', 'act_nocturno_reforma', 'https://images.unsplash.com/photo-1519501025264-65ba15a82390?auto=format&fit=crop&w=1200&q=80', 'Ciudad de noche', 0, 1)
ON CONFLICT(id) DO UPDATE SET
  image_url = excluded.image_url,
  alternative_text = excluded.alternative_text,
  display_order = excluded.display_order,
  is_cover = excluded.is_cover;

INSERT INTO activity_weather_rules (
  id, activity_id, suitable_for_rain, suitable_for_high_temperature, suitable_for_low_temperature,
  minimum_temperature, maximum_temperature, maximum_rain_probability, maximum_wind_speed, weather_tags
) VALUES
  ('weather_act_museo_antropologia', 'act_museo_antropologia', 1, 1, 1, NULL, NULL, NULL, 60, '["museo","interior","historia"]'),
  ('weather_act_bici_chapultepec', 'act_bici_chapultepec', 0, 0, 1, NULL, 29, 35, 24, '["bicicleta","parque","exterior"]'),
  ('weather_act_tacos_centro', 'act_tacos_centro', 1, 1, 1, NULL, NULL, 80, 38, '["gastronomia","mixto","noche"]'),
  ('weather_act_xochimilco', 'act_xochimilco', 0, 0, 1, NULL, 30, 45, 28, '["agua","naturaleza","exterior"]'),
  ('weather_act_lucha_libre', 'act_lucha_libre', 1, 1, 1, NULL, NULL, NULL, 60, '["noche","interior","cultura"]'),
  ('weather_act_coyoacan_frida', 'act_coyoacan_frida', 1, 1, 1, NULL, NULL, 75, 34, '["arte","mercado","mixto"]'),
  ('weather_act_ajusco_senderismo', 'act_ajusco_senderismo', 0, 0, 1, NULL, 27, 30, 22, '["senderismo","bosque","exterior"]'),
  ('weather_act_roma_diseno', 'act_roma_diseno', 1, 1, 1, NULL, NULL, 80, 36, '["diseno","cafe","mixto"]'),
  ('weather_act_castillo_chapultepec', 'act_castillo_chapultepec', 1, 1, 1, NULL, NULL, 70, 32, '["historia","mirador","mixto"]'),
  ('weather_act_unam_murales', 'act_unam_murales', 0, 0, 1, NULL, 29, 35, 26, '["arte","campus","exterior"]'),
  ('weather_act_jamaica_flores', 'act_jamaica_flores', 1, 1, 1, NULL, NULL, NULL, 60, '["mercado","flores","interior"]'),
  ('weather_act_pulque_cantinas', 'act_pulque_cantinas', 1, 1, 1, NULL, NULL, NULL, 60, '["cantina","noche","interior"]'),
  ('weather_act_milpa_alta_mole', 'act_milpa_alta_mole', 1, 1, 1, NULL, NULL, NULL, 60, '["cocina","mole","interior"]'),
  ('weather_act_cerro_estrella', 'act_cerro_estrella', 0, 0, 1, NULL, 28, 25, 22, '["senderismo","mirador","exterior"]'),
  ('weather_act_biblioteca_vasconcelos', 'act_biblioteca_vasconcelos', 1, 1, 1, NULL, NULL, NULL, 60, '["biblioteca","arquitectura","interior"]'),
  ('weather_act_nocturno_reforma', 'act_nocturno_reforma', 0, 1, 1, NULL, NULL, 30, 26, '["fotografia","noche","exterior"]')
ON CONFLICT(activity_id) DO UPDATE SET
  suitable_for_rain = excluded.suitable_for_rain,
  suitable_for_high_temperature = excluded.suitable_for_high_temperature,
  suitable_for_low_temperature = excluded.suitable_for_low_temperature,
  minimum_temperature = excluded.minimum_temperature,
  maximum_temperature = excluded.maximum_temperature,
  maximum_rain_probability = excluded.maximum_rain_probability,
  maximum_wind_speed = excluded.maximum_wind_speed,
  weather_tags = excluded.weather_tags,
  updated_at = CURRENT_TIMESTAMP;

INSERT INTO activity_schedules (id, activity_id, start_datetime, end_datetime, maximum_capacity, status) VALUES
  ('sch_act_museo_antropologia_20260720', 'act_museo_antropologia', '2026-07-20T10:00:00-06:00', '2026-07-20T12:30:00-06:00', 12, 'AVAILABLE'),
  ('sch_act_bici_chapultepec_20260720', 'act_bici_chapultepec', '2026-07-20T08:30:00-06:00', '2026-07-20T10:30:00-06:00', 10, 'AVAILABLE'),
  ('sch_act_tacos_centro_20260720', 'act_tacos_centro', '2026-07-20T18:00:00-06:00', '2026-07-20T21:00:00-06:00', 14, 'AVAILABLE'),
  ('sch_act_xochimilco_20260721', 'act_xochimilco', '2026-07-21T06:00:00-06:00', '2026-07-21T09:30:00-06:00', 16, 'AVAILABLE'),
  ('sch_act_lucha_libre_20260721', 'act_lucha_libre', '2026-07-21T19:30:00-06:00', '2026-07-21T23:00:00-06:00', 12, 'AVAILABLE'),
  ('sch_act_coyoacan_frida_20260722', 'act_coyoacan_frida', '2026-07-22T09:30:00-06:00', '2026-07-22T13:30:00-06:00', 10, 'AVAILABLE'),
  ('sch_act_ajusco_senderismo_20260723', 'act_ajusco_senderismo', '2026-07-23T07:00:00-06:00', '2026-07-23T12:00:00-06:00', 8, 'AVAILABLE'),
  ('sch_act_roma_diseno_20260724', 'act_roma_diseno', '2026-07-24T11:00:00-06:00', '2026-07-24T14:00:00-06:00', 12, 'AVAILABLE'),
  ('sch_act_castillo_chapultepec_20260724', 'act_castillo_chapultepec', '2026-07-24T09:00:00-06:00', '2026-07-24T12:00:00-06:00', 12, 'AVAILABLE'),
  ('sch_act_unam_murales_20260725', 'act_unam_murales', '2026-07-25T10:00:00-06:00', '2026-07-25T13:00:00-06:00', 14, 'AVAILABLE'),
  ('sch_act_jamaica_flores_20260725', 'act_jamaica_flores', '2026-07-25T08:30:00-06:00', '2026-07-25T11:00:00-06:00', 10, 'AVAILABLE'),
  ('sch_act_pulque_cantinas_20260725', 'act_pulque_cantinas', '2026-07-25T18:30:00-06:00', '2026-07-25T22:00:00-06:00', 10, 'AVAILABLE'),
  ('sch_act_milpa_alta_mole_20260726', 'act_milpa_alta_mole', '2026-07-26T10:00:00-06:00', '2026-07-26T15:00:00-06:00', 8, 'AVAILABLE'),
  ('sch_act_cerro_estrella_20260726', 'act_cerro_estrella', '2026-07-26T07:30:00-06:00', '2026-07-26T10:30:00-06:00', 10, 'AVAILABLE'),
  ('sch_act_biblioteca_vasconcelos_20260726', 'act_biblioteca_vasconcelos', '2026-07-26T11:00:00-06:00', '2026-07-26T13:30:00-06:00', 12, 'AVAILABLE'),
  ('sch_act_nocturno_reforma_20260726', 'act_nocturno_reforma', '2026-07-26T19:30:00-06:00', '2026-07-26T22:00:00-06:00', 10, 'AVAILABLE')
ON CONFLICT(id) DO UPDATE SET
  start_datetime = excluded.start_datetime,
  end_datetime = excluded.end_datetime,
  maximum_capacity = excluded.maximum_capacity,
  status = excluded.status,
  updated_at = CURRENT_TIMESTAMP;

INSERT INTO weather_cache (id, location_key, forecast_date, weather_data, expires_at)
VALUES (
  'weather_cdmx_2026-07-11',
  'cdmx',
  '2026-07-11',
  '{"temperature":24,"feelsLike":25,"condition":"Lluvia ligera por la tarde","rainProbability":62,"windSpeed":14,"uvIndex":7,"hasAlert":false}',
  '2026-07-12T00:00:00-06:00'
)
ON CONFLICT(location_key, forecast_date) DO UPDATE SET
  weather_data = excluded.weather_data,
  expires_at = excluded.expires_at,
  updated_at = CURRENT_TIMESTAMP;
